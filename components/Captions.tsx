"use client";
import { useEffect, useState } from "react";
import { AutoText } from "./autosave";
import PlatformIcon from "./PlatformIcon";
import { supabase } from "@/lib/supabase";

export const POST_PLATFORMS = ["Facebook", "Instagram", "LinkedIn", "Substack"] as const;
export const REEL_PLATFORMS = ["Facebook", "Instagram", "LinkedIn", "YouTube"] as const;
const LIMITS: Record<string, number> = { Instagram: 2200, LinkedIn: 3000, YouTube: 5000 };

async function copy(text: string) {
  try { await navigator.clipboard.writeText(text); return true; } catch { return false; }
}


type Version = { id: number; body: string; saved_at: string; who: { name: string } | null };

/** Older versions of one post caption. Putting one back keeps the text you replace in this list, when it is long enough to be saved. */
function History({ postId, platform, onRestored }: { postId: string; platform: string; onRestored: () => void }) {
  const [captionId, setCaptionId] = useState<string | null>(null);
  const [versions, setVersions] = useState<Version[] | null>(null);
  const [error, setError] = useState("");
  const [busy, setBusy] = useState(false);

  useEffect(() => {
    (async () => {
      const db = supabase!;
      const c = await db.from("captions").select("id").eq("post_id", postId).eq("platform", platform).maybeSingle();
      if (c.error || !c.data) return setError("The history couldn't be loaded.");
      setCaptionId(c.data.id);
      const v = await db.from("caption_versions").select("id, body, saved_at, who:people(name)")
        .eq("caption_id", c.data.id).order("saved_at", { ascending: false }).limit(30);
      if (v.error) return setError("The history couldn't be loaded.");
      setVersions(v.data as unknown as Version[]);
    })();
  }, [postId, platform]);

  async function restore(v: Version) {
    if (!captionId || !confirm("Put this older version back? It replaces the caption as it is now, and Barbara will be asked to approve the post again.")) return;
    setBusy(true); setError("");
    const { data, error } = await supabase!.from("captions").update({ body: v.body }).eq("id", captionId).select("id");
    setBusy(false);
    if (error || !data?.length) return setError("That couldn't be restored. Check your connection and try again.");
    onRestored();
  }

  return (
    <div className="rounded-xl border border-line p-3 text-sm">
      <p className="mb-2 text-xs font-medium text-muted">Earlier versions of the {platform} caption</p>
      {error && <p role="alert" className="text-[var(--danger)]">{error}</p>}
      {!error && !versions && <p className="text-muted">Loading…</p>}
      {versions && !versions.length && <p className="text-muted">No earlier versions yet. They appear after the caption has been changed.</p>}
      <ul className="space-y-2">
        {versions?.map((v) => (
          <li key={v.id} className="rounded-lg bg-gold/40 p-2">
            <p className="text-xs text-muted">{new Date(v.saved_at).toLocaleString("en-US", { month: "short", day: "numeric", hour: "numeric", minute: "2-digit" })}{v.who && ` · ${v.who.name}`}</p>
            <p className="mt-1 line-clamp-4 whitespace-pre-wrap">{v.body}</p>
            <button className="btn mt-2" disabled={busy} onClick={() => restore(v)}>Restore this version</button>
          </li>
        ))}
      </ul>
    </div>
  );
}

function Caption({ platform, body, onSave, history }: { platform: string; body: string; onSave: (v: string) => Promise<boolean>; history?: { postId: string; onRestored: () => void } }) {
  const [text, setText] = useState(body);
  const [showHistory, setShowHistory] = useState(false);
  const [note, setNote] = useState("Copy");
  const characters = [...text].length;
  const words = text.trim() ? text.trim().split(/\s+/).length : 0;
  const limit = LIMITS[platform];

  return (
    <div className="space-y-2">
      <AutoText aria-label={`${platform} caption`} value={body} onSave={onSave} onDraft={setText} rows={14}
        placeholder={`Write the ${platform} caption here`} className="!text-[15px] leading-relaxed" />
      <div className="flex items-center justify-between gap-2">
        <p className={`text-xs ${limit && characters > limit ? "font-semibold text-[var(--danger)]" : "text-muted"}`}>
          {platform} · {characters.toLocaleString()}{limit ? ` / ${limit.toLocaleString()}` : ""} characters · {words} words
        </p>
        <div className="flex gap-2">
          {history && <button className="btn" aria-expanded={showHistory} onClick={() => setShowHistory((v) => !v)}>History</button>}
          <button className="btn" disabled={!text} onClick={async () => {
            setNote((await copy(text)) ? "Copied ✓" : "Select and copy by hand");
            setTimeout(() => setNote("Copy"), 2000);
          }}>{note}</button>
        </div>
      </div>
      {history && showHistory && <History postId={history.postId} platform={platform} onRestored={() => { setShowHistory(false); history.onRestored(); }} />}
    </div>
  );
}

export default function Captions({ captions, onSave, platforms = POST_PLATFORMS, history }: {
  captions: { platform: string; body: string }[]; platforms?: readonly string[];
  history?: { postId: string; onRestored: () => void }; // posts only
  onSave: (platform: string, body: string) => Promise<boolean>;
}) {
  const [tab, setTab] = useState<string>("Facebook");
  return (
    <section className="rounded-2xl border border-line bg-card p-4">
      <h3 className="mb-2 text-sm font-semibold">Captions</h3>
      <div role="tablist" className="mb-3 grid grid-cols-4 gap-1.5 rounded-2xl border border-line bg-gold/50 p-1.5">
        {platforms.map((p) => {
          const filled = !!captions.find((c) => c.platform === p)?.body;
          return (
            <button key={p} role="tab" aria-selected={tab === p} aria-label={p} title={p} onClick={() => setTab(p)}
              className={`relative grid h-11 place-items-center rounded-xl transition-colors ${tab === p ? "bg-card ring-2 ring-[var(--primary)]" : "opacity-70 hover:bg-card/60 hover:opacity-100"}`}>
              <span className="relative">
                <PlatformIcon platform={p} size={26} />
                {filled && <span title="Caption written" className="absolute -right-1.5 -top-1 h-2 w-2 rounded-full border border-card bg-flame" />}
              </span>
            </button>
          );
        })}
      </div>
      {/* All of them stay loaded so switching tabs never loses typing. */}
      {platforms.map((p) => (
        <div key={p} hidden={tab !== p}>
          <Caption platform={p} body={captions.find((c) => c.platform === p)?.body ?? ""} onSave={(v) => onSave(p, v)} history={history} />
        </div>
      ))}
    </section>
  );
}
