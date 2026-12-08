// Side panels: a read-only look at a post or reel, and the "Add" form.
// (Step 3 replaces the post preview with the full editor.)
"use client";
import { useState } from "react";
import { FORMATS, Post, Reel, SLOTS, THEMES, niceDate } from "@/lib/types";
import { supabase } from "@/lib/supabase";
import { ApprovalBadge, SidePanel, StatusDot, ThemeTag } from "./ui";

const Block = ({ label, children, gold = false }: { label: string; children: React.ReactNode; gold?: boolean }) => (
  <section className={`rounded-2xl border border-line p-4 ${gold ? "bg-gold/50" : "bg-card"}`}>
    <h3 className="mb-1 text-xs font-semibold text-muted">{label}</h3>{children}
  </section>
);

export function PostPreview({ post, onClose }: { post: Post; onClose: () => void }) {
  const captions = post.captions.filter((c) => c.body);
  return (
    <SidePanel title={`Post ${post.post_number}`} onClose={onClose}>
      <p className="text-sm text-muted">{niceDate(post.post_date)} · {post.time_slot}{post.format && ` · ${post.format}`}</p>
      <p className="text-xl font-semibold">{post.opening_line || "No opening line yet"}</p>
      <div className="flex flex-wrap items-center gap-2">
        <ThemeTag theme={post.theme} />
        <span className="flex items-center gap-1.5 text-xs"><StatusDot status={post.status} />{post.status}</span>
        {!(post.status === "Posted" && post.approval === "Pending") && <ApprovalBadge approval={post.approval} />}
      </div>
      <Block label="Barbara's direction" gold>{post.direction || "No direction yet."}</Block>
      <Block label="Call to action">{post.call_to_action || "None set."}<p className="text-sm text-muted">{post.pathway}</p></Block>
      <Block label="Posting material">
        {post.materials.length ? post.materials.map((m) => (
          <a key={m.id} href={m.url ?? undefined} target="_blank" rel="noreferrer" className="block underline">{m.label || m.url}</a>
        )) : <p className="text-muted">Nothing attached yet.</p>}
      </Block>
      {["Facebook", "Instagram", "LinkedIn", "Substack"].map((name) => {
        const c = captions.find((x) => x.platform === name);
        return c && (
          <details key={name} className="rounded-2xl border border-line bg-card p-4">
            <summary className="cursor-pointer font-medium">{name} caption</summary>
            <p className="mt-3 whitespace-pre-wrap break-words text-sm">{c.body}</p>
          </details>
        );
      })}
      {!captions.length && <p className="text-sm text-muted">No captions written yet.</p>}
    </SidePanel>
  );
}

export function ReelPreview({ reel, onClose }: { reel: Reel; onClose: () => void }) {
  return (
    <SidePanel title="Reel" onClose={onClose}>
      <p className="text-xl font-semibold">{reel.title}</p>
      {reel.planned_date && <p className="text-sm text-muted">Planned for {niceDate(reel.planned_date)}</p>}
      {reel.url
        ? <a className="underline" href={reel.url} target="_blank" rel="noreferrer">Watch or open the video</a>
        : <p className="text-muted">No video link added yet.</p>}
    </SidePanel>
  );
}

export function AddPanel({ date, onClose, onSaved }: { date: string; onClose: () => void; onSaved: () => void }) {
  const [kind, setKind] = useState<"post" | "reel">("post");
  const [form, setForm] = useState({ date, slot: "Afternoon", theme: "", format: "", text: "", url: "" });
  const [error, setError] = useState("");
  const [busy, setBusy] = useState(false);
  const set = (k: string) => (e: React.ChangeEvent<HTMLInputElement | HTMLSelectElement>) =>
    setForm({ ...form, [k]: e.target.value });

  async function save(e: React.FormEvent) {
    e.preventDefault();
    setBusy(true);
    const { error } = kind === "post"
      ? await supabase!.from("posts").insert({ post_date: form.date, time_slot: form.slot,
          theme: form.theme || null, format: form.format || null, opening_line: form.text })
      : await supabase!.from("reels").insert({ title: form.text, planned_date: form.date, url: form.url || null });
    setBusy(false);
    if (error) return setError("That couldn't be saved. A reel link must start with https://, and two reels on one day need different titles.");
    onSaved();
    onClose();
  }

  return (
    <SidePanel title="Add to calendar" onClose={onClose}>
      <div className="grid grid-cols-2 gap-2">
        {(["post", "reel"] as const).map((k) => (
          <button key={k} type="button" onClick={() => setKind(k)} className={`btn ${kind === k ? "btn-primary" : ""}`}>
            {k === "post" ? "Post" : "Reel"}</button>
        ))}
      </div>
      <form onSubmit={save} className="space-y-3">
        <label className="block text-sm font-medium">Date
          <input type="date" required className="field mt-1" value={form.date} onChange={set("date")} /></label>
        <label className="block text-sm font-medium">{kind === "post" ? "Opening line" : "Title"}
          <input className="field mt-1" required={kind === "reel"} value={form.text} onChange={set("text")} /></label>
        {kind === "post" ? (
          <>
            {([["slot", "Time of day", SLOTS], ["theme", "Theme", THEMES], ["format", "Format", FORMATS]] as const).map(([k, label, options]) => (
              <label key={k} className="block text-sm font-medium">{label}
                <select className="field mt-1" value={form[k]} onChange={set(k)}>
                  {k !== "slot" && <option value="">Choose later</option>}
                  {options.map((o) => <option key={o}>{o}</option>)}
                </select></label>
            ))}
          </>
        ) : (
          <label className="block text-sm font-medium">Video link (optional)
            <input type="url" className="field mt-1" placeholder="https://" value={form.url} onChange={set("url")} /></label>
        )}
        {error && <p className="text-sm text-rose-600">{error}</p>}
        <button className="btn btn-primary w-full" disabled={busy}>{busy ? "Saving…" : `Add ${kind}`}</button>
      </form>
    </SidePanel>
  );
}
