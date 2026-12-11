// Open a reel to change its title, link, length, date and the posts it covers.
// Everything saves by itself, just like the post editor.
"use client";
import { useCallback, useState } from "react";
import { supabase } from "@/lib/supabase";
import { Post, Reel, niceDate } from "@/lib/types";
import { AutoText, useSaver } from "./autosave";
import { SidePanel, VideoIcon } from "./ui";

const toClock = (s: number | null) => (s ? `${Math.floor(s / 60)}:${String(s % 60).padStart(2, "0")}` : "");
/** "1:30" or "90" becomes seconds. Empty means none. Anything else is not understood (NaN). */
function toSeconds(text: string) {
  const t = text.trim();
  if (!t) return null;
  const m = t.match(/^(\d+):([0-5]?\d)$/) ?? t.match(/^()(\d+)$/);
  return m ? Number(m[1] || 0) * 60 + Number(m[2]) : NaN;
}

export default function ReelEditor({ reel, posts, canEdit, onClose, onChanged }: {
  reel: Reel; posts: Post[]; canEdit: boolean; onClose: () => void; onChanged: () => void;
}) {
  const { state, save } = useSaver(onChanged);
  const [lengthNote, setLengthNote] = useState("");
  const [find, setFind] = useState("");
  const [error, setError] = useState("");
  const covered = new Set(reel.reel_posts.map((r) => r.post_id));

  const update = (column: string, value: string | number | null) =>
    save(column, () => supabase!.from("reels").update({ [column]: value }).eq("id", reel.id).select("id"));

  const close = useCallback(() => {
    (document.activeElement as HTMLElement | null)?.blur(); // saves the box being typed in
    if (state === "error" && !confirm("Some changes couldn't be saved. Close anyway and lose them?")) return;
    onClose();
  }, [state, onClose]);

  async function toggle(postId: string) {
    setError("");
    const { error } = covered.has(postId)
      ? await supabase!.from("reel_posts").delete().eq("reel_id", reel.id).eq("post_id", postId)
      : await supabase!.from("reel_posts").insert({ reel_id: reel.id, post_id: postId });
    if (error) return setError("That didn't save. Please try again.");
    onChanged();
  }

  async function remove() {
    if (!confirm(`Delete the reel "${reel.title}"? This can't be undone.`)) return;
    const { error } = await supabase!.from("reels").delete().eq("id", reel.id);
    if (error) return setError("That couldn't be deleted. Please try again.");
    onClose();
    onChanged();
  }

  const shown = posts
    .filter((p) => !find.trim() || `post ${p.post_number} ${p.opening_line}`.toLowerCase().includes(find.trim().toLowerCase()))
    .sort((a, b) => a.post_date.localeCompare(b.post_date) || a.post_number - b.post_number);
  const indicator = { idle: "", saving: "Saving…", saved: "Saved ✓", error: "Not saved. Check your connection." }[state];

  return (
    <SidePanel title="Reel" onClose={close}
      status={<span aria-live="polite" className={`text-sm ${state === "error" ? "text-rose-600" : "text-muted"}`}>{indicator}</span>}>
      <section className="space-y-3 rounded-2xl border border-line bg-card p-4">
        <label className="block text-xs font-medium text-muted">Title
          {canEdit
            ? <AutoText aria-label="Reel title" multiline={false} className="mt-1 text-ink" value={reel.title}
                onSave={(v) => (v.trim() ? update("title", v.trim()) : Promise.resolve(false))} />
            : <span className="mt-1 block text-lg font-semibold text-ink">{reel.title}</span>}
        </label>

        <label className="block text-xs font-medium text-muted">Planned post date
          {canEdit
            ? <input type="date" className="field mt-1 text-ink" value={reel.planned_date ?? ""}
                onChange={(e) => e.target.value && update("planned_date", e.target.value)} />
            : <span className="mt-1 block text-base text-ink">{reel.planned_date ? niceDate(reel.planned_date) : "Not set"}</span>}
        </label>

        <label className="block text-xs font-medium text-muted">Length (minutes:seconds, for example 0:45)
          {canEdit
            ? <AutoText aria-label="Reel length" multiline={false} className="mt-1 text-ink" placeholder="0:45" value={toClock(reel.length_seconds)}
                onDraft={(v) => { if (!Number.isNaN(toSeconds(v)) && toSeconds(v) !== 0) setLengthNote(""); }}
                onSave={async (v) => {
                  const s = toSeconds(v);
                  if (Number.isNaN(s) || s === 0) { setLengthNote("Please write it like 0:45, or leave it empty."); return false; }
                  setLengthNote("");
                  return update("length_seconds", s);
                }} />
            : <span className="mt-1 block text-base text-ink">{toClock(reel.length_seconds) || "Not set"}</span>}
          {lengthNote && <span className="mt-1 block text-rose-600">{lengthNote}</span>}
        </label>
      </section>

      <section className="space-y-2 rounded-2xl border border-line bg-card p-4">
        <h3 className="text-sm font-semibold">Video link</h3>
        {canEdit && (
          <>
            <AutoText aria-label="Video link" multiline={false} placeholder="Paste the Drive, Canva or Dropbox link when the reel is ready"
              value={reel.url ?? ""}
              onSave={(v) => {
                const t = v.trim();
                // People often paste links without "https://".
                return update("url", t ? (/^https?:\/\//i.test(t) ? t : `https://${t}`) : null);
              }} />
            <p className="text-xs text-muted">You can leave this empty and add it later, once the reel is uploaded.</p>
          </>
        )}
        {reel.url
          ? <a href={reel.url} target="_blank" rel="noreferrer" className="flex items-center gap-2 underline"><VideoIcon className="h-4 w-4" />Open the video</a>
          : <p className="text-sm text-muted">No video link added yet.</p>}
      </section>

      <section className="space-y-2 rounded-2xl border border-line bg-card p-4">
        <h3 className="text-sm font-semibold">Posts this reel covers</h3>
        <input className="field" type="search" aria-label="Find a post" placeholder="Find a post" value={find} onChange={(e) => setFind(e.target.value)} />
        <ul className="max-h-72 space-y-1 overflow-y-auto">
          {shown.map((p) => (
            <li key={p.id}>
              <label className={`flex items-start gap-3 rounded-xl p-2 ${canEdit ? "cursor-pointer hover:bg-gold/50" : ""} ${covered.has(p.id) ? "bg-gold/40" : ""}`}>
                <input type="checkbox" className="mt-1 h-4 w-4 accent-[var(--flame)]" checked={covered.has(p.id)} disabled={!canEdit} onChange={() => toggle(p.id)} />
                <span className="min-w-0 text-sm">
                  <span className="block text-xs text-muted">Post {p.post_number} · {niceDate(p.post_date)}</span>
                  <span className="block truncate">{p.opening_line || "No opening line yet"}</span>
                </span>
              </label>
            </li>
          ))}
          {!shown.length && <li className="p-2 text-sm text-muted">No posts match that.</li>}
        </ul>
        {!canEdit && !covered.size && <p className="text-sm text-muted">No posts linked yet.</p>}
      </section>

      {error && <p role="alert" className="text-sm text-rose-600">{error}</p>}
      {canEdit && <button className="btn text-rose-600" onClick={remove}>Delete this reel</button>}
    </SidePanel>
  );
}
