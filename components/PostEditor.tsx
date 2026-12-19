// The post editor. Everything saves by itself.
"use client";
import { useCallback, useEffect, useState } from "react";
import { supabase } from "@/lib/supabase";
import { FORMATS, PATHWAYS, Post, SLOTS, STATUSES, THEMES } from "@/lib/types";
import { AutoText, useSaver } from "./autosave";
import Captions from "./Captions";
import Materials from "./Materials";
import { ApproveBar, Comments } from "./Review";
import { ApprovalBadge, SidePanel } from "./ui";

const CTAS = ["Comment your question", "Send me a message", "Share with someone", "Save this post", "Explore the Academy (link)", "None"];

export default function PostEditor({ post, canEdit, onClose, onChanged }: {
  post: Post; canEdit: boolean; onClose: () => void; onChanged: () => void;
}) {
  const { state, save, unsaved } = useSaver(onChanged);

  const field = (column: string, value: string | null) =>
    save(column, () => supabase!.from("posts").update({ [column]: value }).eq("id", post.id).select("id"));
  const caption = (platform: string, body: string) =>
    save(platform, () => supabase!.from("captions").update({ body }).eq("post_id", post.id).eq("platform", platform).select("id"));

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
    if (!confirm(`Delete Post ${post.post_number} and its captions? This can't be undone.`)) return;
    const { error } = await supabase!.from("posts").delete().eq("id", post.id);
    if (error) return alert("That couldn't be deleted. Please try again.");
    onClose();
    onChanged();
  }

  // Dropdowns save as soon as you pick.
  const Select = ({ column, label, options, empty }: { column: keyof Post; label: string; options: readonly string[]; empty?: boolean }) => (
    <PickOne label={label} value={(post[column] as string) ?? ""} options={options} empty={empty} disabled={!canEdit}
      onPick={(v) => field(column, v || null)} />
  );

  const indicator = { idle: "", saving: "Saving…", saved: "Saved ✓", error: "Not saved. Check your connection." }[state];

  return (
    <SidePanel title={`Post ${post.post_number}`} onClose={close} footer={<ApproveBar id={post.id} approval={post.approval} onChanged={onChanged} />}
      status={<span aria-live="polite" className={`text-sm ${state === "error" ? "text-[var(--danger)]" : "text-muted"}`}>{indicator}</span>}>
      <div className="flex items-end gap-3">
        <div className="flex-1">{Select({ column: "status", label: "Status", options: STATUSES })}</div>
        <div className="pb-2.5"><ApprovalBadge approval={post.approval} /></div>
      </div>

      <section className="rounded-2xl border border-line bg-gold/50 p-4">
        <h3 className="mb-2 text-sm font-semibold">Barbara's direction</h3>
        {canEdit
          ? <AutoText aria-label="Barbara's direction" value={post.direction} rows={3} onSave={(v) => field("direction", v)} />
          : <p className="whitespace-pre-wrap">{post.direction || "No direction yet."}</p>}
      </section>

      <section className="rounded-2xl border border-line bg-card p-4">
        <h3 className="mb-2 text-sm font-semibold">Opening line</h3>
        {canEdit
          ? <AutoText aria-label="Opening line" value={post.opening_line} rows={2} onSave={(v) => field("opening_line", v)} />
          : <p>{post.opening_line}</p>}
      </section>

      <Materials post={post} canEdit={canEdit} onChanged={onChanged} />
      <Captions captions={post.captions} onSave={caption} history={{ postId: post.id, onRestored: onChanged }} />

      <section className="rounded-2xl border border-line bg-card p-4">
        <h3 className="mb-3 text-sm font-semibold">Details</h3>
        <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
          <label className="block text-xs font-medium text-muted">Date
            <input type="date" className="field mt-1 text-ink" value={post.post_date} disabled={!canEdit}
              onChange={(e) => e.target.value && field("post_date", e.target.value)} /></label>
          {Select({ column: "time_slot", label: "Time of day", options: SLOTS })}
          {Select({ column: "theme", label: "Theme", options: THEMES, empty: true })}
          {Select({ column: "format", label: "Format", options: FORMATS, empty: true })}
          <div className="sm:col-span-2">{Select({ column: "pathway", label: "Academy pathway", options: PATHWAYS, empty: true })}</div>
          <label className="block text-xs font-medium text-muted sm:col-span-2">Call to action
            {canEdit
              ? <AutoText aria-label="Call to action" multiline={false} list="ctas" value={post.call_to_action} className="mt-1 text-ink" onSave={(v) => field("call_to_action", v)} />
              : <span className="mt-1 block text-base text-ink">{post.call_to_action}</span>}
            <datalist id="ctas">{CTAS.map((c) => <option key={c} value={c} />)}</datalist>
          </label>
        </div>
      </section>

      <Comments id={post.id} comments={post.comments} canEdit={canEdit} onChanged={onChanged} />

      {canEdit && <button className="btn text-[var(--danger)]" onClick={remove}>Delete this post</button>}
    </SidePanel>
  );
}

function PickOne({ label, value, options, empty, disabled, onPick }: {
  label: string; value: string; options: readonly string[]; empty?: boolean; disabled: boolean; onPick: (v: string) => Promise<boolean>;
}) {
  const [chosen, setChosen] = useState(value); // shows your pick immediately
  useEffect(() => setChosen(value), [value]);
  return (
    <label className="block text-xs font-medium text-muted">{label}
      <select className="field mt-1 text-ink" value={chosen} disabled={disabled}
        onChange={async (e) => { setChosen(e.target.value); if (!(await onPick(e.target.value))) setChosen(value); }}>
        {empty && <option value="">Not set</option>}
        {options.map((o) => <option key={o}>{o}</option>)}
      </select>
    </label>
  );
}
