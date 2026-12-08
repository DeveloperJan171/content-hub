// Posting material: links (Drive, Canva, Dropbox, any web address) and uploaded files.
"use client";
import { useEffect, useState } from "react";
import { supabase } from "@/lib/supabase";
import type { Material, Post } from "@/lib/types";

const IMAGE = /\.(png|jpe?g|gif|webp)(\?|$)/i;
const MAX_MB = 50; // Supabase free plan limit per file

function source(url: string) {
  const host = (() => { try { return new URL(url).hostname; } catch { return ""; } })();
  if (host.endsWith("drive.google.com") || host.endsWith("docs.google.com")) return "Google Drive";
  if (host.endsWith("canva.com") || host.endsWith("canva.link")) return "Canva";
  if (host.endsWith("dropbox.com")) return "Dropbox";
  return host.replace(/^www\./, "") || "Link";
}

/** A small picture where one is available, otherwise an icon. */
function Thumb({ src, icon }: { src: string | null; icon: string }) {
  const [broken, setBroken] = useState(false);
  return (
    <span className="grid h-14 w-14 shrink-0 place-items-center overflow-hidden rounded-xl bg-gold/60 text-xl">
      {src && !broken
        // eslint-disable-next-line @next/next/no-img-element
        ? <img src={src} alt="" referrerPolicy="no-referrer" onError={() => setBroken(true)} className="h-full w-full object-cover" />
        : icon}
    </span>
  );
}

function Item({ material, canEdit, onRemove }: { material: Material; canEdit: boolean; onRemove: () => void }) {
  const [fileUrl, setFileUrl] = useState<string | null>(null);

  // Uploaded files are private, so ask for a temporary address to show them.
  useEffect(() => {
    if (!material.file_path) return;
    supabase!.storage.from("materials").createSignedUrl(material.file_path, 60 * 60 * 8)
      .then(({ data }) => setFileUrl(data?.signedUrl ?? null));
  }, [material.file_path]);

  const href = material.url ?? fileUrl;
  const drive = material.url?.match(/drive\.google\.com\/(?:file\/d\/|open\?id=)([\w-]+)/)?.[1];
  const name = material.label || material.file_path || material.url || "";
  const isImage = IMAGE.test(material.file_path ?? material.url ?? "");
  const preview = drive ? `https://drive.google.com/thumbnail?id=${drive}&sz=w200` : isImage ? href : null;
  const icon = isImage || /\.(png|jpe?g)$/i.test(name) ? "🖼️" : /\.(mp4|mov|webm)$/i.test(name) ? "🎬" : material.file_path ? "📄" : "🔗";

  return (
    <li className="flex items-center gap-3">
      <Thumb src={preview} icon={icon} />
      <a href={href ?? undefined} target="_blank" rel="noreferrer" className="min-w-0 flex-1">
        <span className="block truncate font-medium underline">{material.label || "Open material"}</span>
        <span className="text-xs text-muted">{material.url ? source(material.url) : "Uploaded file"}</span>
      </a>
      {canEdit && <button className="btn" onClick={onRemove}>Remove</button>}
    </li>
  );
}

export default function Materials({ post, canEdit, onChanged }: { post: Post; canEdit: boolean; onChanged: () => void }) {
  const [url, setUrl] = useState("");
  const [label, setLabel] = useState("");
  const [busy, setBusy] = useState("");
  const [error, setError] = useState("");
  const items = [...post.materials].sort((a, b) => a.position - b.position);
  const position = items.length ? items[items.length - 1].position + 1 : 0;

  async function addLink(e: React.FormEvent) {
    e.preventDefault();
    // People often paste links without "https://".
    const address = /^https?:\/\//i.test(url.trim()) ? url.trim() : `https://${url.trim()}`;
    setBusy("link"); setError("");
    const { error } = await supabase!.from("materials")
      .insert({ post_id: post.id, url: address, label: label.trim() || source(address), position });
    setBusy("");
    if (error) return setError("That link couldn't be added. Please check it and try again.");
    setUrl(""); setLabel(""); onChanged();
  }

  async function upload(e: React.ChangeEvent<HTMLInputElement>) {
    const file = e.target.files?.[0];
    e.target.value = "";
    if (!file) return;
    if (file.size > MAX_MB * 1024 * 1024) return setError(`That file is over ${MAX_MB} MB. Put it in Google Drive and add the link instead.`);
    setBusy("file"); setError("");
    const safeName = file.name.replace(/[^\w.-]+/g, "_");
    const path = `${post.id}/${Date.now()}-${safeName}`;
    const sent = await supabase!.storage.from("materials").upload(path, file);
    const added = sent.error ? sent : await supabase!.from("materials")
      .insert({ post_id: post.id, file_path: path, label: file.name, position });
    setBusy("");
    if (added.error) return setError("The upload didn't work. Please try again.");
    onChanged();
  }

  async function remove(m: Material) {
    if (!confirm(`Remove "${m.label || "this material"}" from this post?`)) return;
    const { error } = await supabase!.from("materials").delete().eq("id", m.id);
    if (error) return setError("That couldn't be removed. Please try again.");
    if (m.file_path) await supabase!.storage.from("materials").remove([m.file_path]);
    onChanged();
  }

  return (
    <section className="space-y-3 rounded-2xl border border-line bg-card p-4">
      <h3 className="text-sm font-semibold">Posting material</h3>
      {items.length
        ? <ul className="space-y-3">{items.map((m) => <Item key={m.id} material={m} canEdit={canEdit} onRemove={() => remove(m)} />)}</ul>
        : <p className="text-sm text-muted">No graphic or video yet.</p>}
      {canEdit && (
        <>
          <form onSubmit={addLink} className="space-y-2 border-t border-line pt-3">
            <input className="field" aria-label="Link" placeholder="Paste a Drive, Canva, Dropbox or web link" required value={url} onChange={(e) => setUrl(e.target.value)} />
            <div className="flex gap-2">
              <input className="field" aria-label="Link name" placeholder="Name (e.g. Graphic, Reel)" value={label} onChange={(e) => setLabel(e.target.value)} />
              <button className="btn shrink-0" disabled={busy === "link"}>Add link</button>
            </div>
          </form>
          <label className="btn inline-block">
            {busy === "file" ? "Uploading…" : "Upload a file or image"}
            <input type="file" className="sr-only" onChange={upload} disabled={busy === "file"} />
          </label>
        </>
      )}
      {error && <p className="text-sm text-rose-600">{error}</p>}
    </section>
  );
}
