// The reel editor. It works like the post editor: status, approval, the video link,
// captions for each platform, details and comments. Everything saves by itself.
"use client";
import { useCallback, useEffect, useState } from "react";
import { supabase } from "@/lib/supabase";
import { Reel, STATUSES, niceDate } from "@/lib/types";
import { AutoText, useSaver } from "./autosave";
import Captions, { REEL_PLATFORMS } from "./Captions";
import { ApproveBar, Comments } from "./Review";
import PreviewModal, { driveId, previewFor } from "./Preview";
import { ApprovalBadge, SidePanel, VideoIcon } from "./ui";

const toClock = (s: number | null) => (s ? `${Math.floor(s / 60)}:${String(s % 60).padStart(2, "0")}` : "");
/** "1:30" or "90" becomes seconds. Empty means none. Anything else is not understood (NaN). */
function toSeconds(text: string) {
  const t = text.trim();
  if (!t) return null;
  const m = t.match(/^(\d+):([0-5]?\d)$/) ?? t.match(/^()(\d+)$/);
  return m ? Number(m[1] || 0) * 60 + Number(m[2]) : NaN;
}

export default function ReelEditor({ reel, canEdit, onClose, onChanged }: {
  reel: Reel; canEdit: boolean; onClose: () => void; onChanged: () => void;
}) {
  const { state, save, unsaved } = useSaver(onChanged);
  const [lengthNote, setLengthNote] = useState("");
  const [error, setError] = useState("");
  const [status, setStatus] = useState(reel.status); // shows your pick immediately
  const [playing, setPlaying] = useState(false);
  const source = previewFor(reel.url);
  const drive = driveId(reel.url);
  useEffect(() => setStatus(reel.status), [reel.status]);

  const update = (column: string, value: string | number | null) =>
    save(column, () => supabase!.from("reels").update({ [column]: value }).eq("id", reel.id).select("id"));
  const caption = (platform: string, body: string) =>
    save(platform, () => supabase!.from("reel_captions").update({ body }).eq("reel_id", reel.id).eq("platform", platform).select("id"));

  // Warn before closing the browser tab while something is still unsaved.
  useEffect(() => {
    const warn = (e: BeforeUnloadEvent) => { if (unsaved()) e.preventDefault(); };
    window.addEventListener("beforeunload", warn);
    return () => window.removeEventListener("beforeunload", warn);
  });

  const close = useCallback(() => {
    (document.activeElement as HTMLElement | null)?.blur(); // saves the box being typed in
    if (state === "error" && !confirm("Some changes couldn't be saved. Close anyway and lose them?")) return;
    onClose();
  }, [state, onClose]);

  async function remove() {
    if (!confirm(`Delete the reel "${reel.title}" and its captions? This can't be undone.`)) return;
    const { error } = await supabase!.from("reels").delete().eq("id", reel.id);
    if (error) return setError("That couldn't be deleted. Please try again.");
    onClose();
    onChanged();
  }

  const indicator = { idle: "", saving: "Saving…", saved: "Saved ✓", error: "Not saved. Check your connection." }[state];

  return (
    <SidePanel title="Reel" onClose={close} footer={<ApproveBar kind="reel" id={reel.id} approval={reel.approval} onChanged={onChanged} />}
      status={<span aria-live="polite" className={`text-sm ${state === "error" ? "text-[var(--danger)]" : "text-muted"}`}>{indicator}</span>}>
      <div className="flex items-end gap-3">
        <label className="block flex-1 text-xs font-medium text-muted">Status
          <select className="field mt-1 text-ink" value={status} disabled={!canEdit}
            onChange={async (e) => { const v = e.target.value; setStatus(v); if (!(await update("status", v))) setStatus(reel.status); }}>
            {STATUSES.map((o) => <option key={o}>{o}</option>)}
          </select>
        </label>
        <div className="pb-2.5"><ApprovalBadge approval={reel.approval} /></div>
      </div>

      <section className="space-y-2 rounded-2xl border border-line bg-card p-4">
        <h3 className="text-sm font-semibold">Reel title</h3>
        {canEdit
          ? <AutoText aria-label="Reel title" multiline={false} value={reel.title}
              onSave={(v) => (v.trim() ? update("title", v.trim()) : Promise.resolve(false))} />
          : <p className="text-lg font-semibold">{reel.title}</p>}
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
        {reel.url && source && (
          <button type="button" onClick={() => setPlaying(true)} aria-label={`Play ${reel.title}`}
            className="group relative grid aspect-video w-full place-items-center overflow-hidden rounded-xl bg-[#0b1736]">
            {drive && (
              // eslint-disable-next-line @next/next/no-img-element
              <img src={`https://drive.google.com/thumbnail?id=${drive}&sz=w640`} alt="" referrerPolicy="no-referrer"
                onError={(e) => { e.currentTarget.style.display = "none"; }} className="absolute inset-0 h-full w-full object-cover" />
            )}
            <span className="relative grid h-14 w-14 place-items-center rounded-full bg-white/90 text-[#10244d] transition-transform group-hover:scale-105">
              <svg viewBox="0 0 24 24" className="h-7 w-7" fill="currentColor" aria-hidden><path d="M8 5.500v13l11-6.500z" /></svg>
            </span>
            <span className="absolute bottom-2 left-3 text-xs font-medium text-white drop-shadow">Play reel</span>
          </button>
        )}
        {reel.url
          ? <a href={reel.url} target="_blank" rel="noreferrer" className="flex items-center gap-2 underline"><VideoIcon className="h-4 w-4" />Open in a new tab</a>
          : <p className="text-sm text-muted">No video link added yet.</p>}
        {playing && source && <PreviewModal title={reel.title} source={source} openUrl={reel.url} onClose={() => setPlaying(false)} />}
      </section>

      <Captions captions={reel.reel_captions} platforms={REEL_PLATFORMS} onSave={caption} />

      <section className="rounded-2xl border border-line bg-card p-4">
        <h3 className="mb-3 text-sm font-semibold">Details</h3>
        <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
          <label className="block text-xs font-medium text-muted">Planned post date
            {canEdit
              ? <input type="date" className="field mt-1 text-ink" value={reel.planned_date ?? ""}
                  onChange={(e) => e.target.value && update("planned_date", e.target.value)} />
              : <span className="mt-1 block text-base text-ink">{reel.planned_date ? niceDate(reel.planned_date) : "Not set"}</span>}
          </label>

          <label className="block text-xs font-medium text-muted">Length (minutes:seconds, like 0:45)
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
            {lengthNote && <span className="mt-1 block text-[var(--danger)]">{lengthNote}</span>}
          </label>
        </div>
      </section>

      <Comments kind="reel" id={reel.id} comments={reel.reel_comments} canEdit={canEdit} onChanged={onChanged} />

      {error && <p role="alert" className="text-sm text-[var(--danger)]">{error}</p>}
      {canEdit && <button className="btn text-[var(--danger)]" onClick={remove}>Delete this reel</button>}
    </SidePanel>
  );
}
