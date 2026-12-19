// Approval buttons and the comment thread. Works the same for you and Barbara.
"use client";
import { useState } from "react";
import { supabase } from "@/lib/supabase";
import type { Comment } from "@/lib/types";

/** Stays at the bottom of the panel so it is always within thumb reach on a phone. */
export function ApproveBar({ id, approval, kind = "post", onChanged }: {
  id: string; approval: string; kind?: "post" | "reel"; onChanged: () => void;
}) {
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");
  const approved = approval === "Approved";
  const changes = approval === "Changes requested";

  async function set(value: string) {
    setBusy(true); setError("");
    // The database records who did it and when.
    const { error } = kind === "reel"
      ? await supabase!.rpc("set_reel_approval", { p_reel: id, p_value: value })
      : await supabase!.rpc("set_approval", { p_post: id, p_value: value });
    setBusy(false);
    if (error) return setError("That didn't save. Please try again.");
    onChanged();
  }

  return (
    <div className="space-y-2">
      <div className="grid grid-cols-2 gap-2">
        <button disabled={busy || approved} onClick={() => set("Approved")}
          className="btn btn-primary !py-3 !text-base">{approved ? "✓ Approved" : "Approve"}</button>
        <button disabled={busy || changes} onClick={() => set("Changes requested")}
          className="btn !py-3 !text-base">{changes ? "Changes requested" : "Request changes"}</button>
      </div>
      {approval !== "Pending" && (
        <button className="w-full text-xs text-muted underline" disabled={busy} onClick={() => set("Pending")}>
          Undo and set back to waiting</button>
      )}
      {changes && <p className="text-xs text-muted">Add a comment below so everyone knows what to change.</p>}
      {error && <p role="alert" className="text-sm text-[var(--danger)]">{error}</p>}
    </div>
  );
}

const when = (iso: string) =>
  new Date(iso).toLocaleString("en-US", { month: "short", day: "numeric", hour: "numeric", minute: "2-digit" });

export function Comments({ id, comments, kind = "post", canEdit, onChanged }: {
  id: string; comments: Comment[]; kind?: "post" | "reel"; canEdit: boolean; onChanged: () => void;
}) {
  const table = kind === "reel" ? "reel_comments" : "comments";
  const [text, setText] = useState("");
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");
  const list = [...comments].sort((a, b) => a.created_at.localeCompare(b.created_at));

  async function send(e: React.FormEvent) {
    e.preventDefault();
    if (!text.trim()) return;
    setBusy(true); setError("");
    const { error } = await supabase!.from(table).insert(kind === "reel" ? { reel_id: id, body: text.trim() } : { post_id: id, body: text.trim() });
    setBusy(false);
    if (error) return setError("The comment wasn't sent. Your text is still here, so please try again.");
    setText(""); onChanged();
  }

  async function remove(id: string) {
    if (!confirm("Delete this comment?")) return;
    const { error } = await supabase!.from(table).delete().eq("id", id);
    if (error) return setError("That couldn't be deleted.");
    onChanged();
  }

  return (
    <section className="space-y-3 rounded-2xl border border-line bg-card p-4">
      <h3 className="text-sm font-semibold">Comments</h3>
      {list.length === 0 && <p className="text-sm text-muted">No comments yet. Questions and notes about this {kind} go here.</p>}
      <ul className="space-y-3">
        {list.map((c) => (
          <li key={c.id} className="rounded-xl bg-cream p-3">
            <p className="flex items-center justify-between text-xs text-muted">
              <span><b className="text-ink">{c.author?.name ?? "Someone"}</b> · {when(c.created_at)}</span>
              {canEdit && <button className="underline" onClick={() => remove(c.id)}>Delete</button>}
            </p>
            <p className="mt-1 whitespace-pre-wrap break-words text-sm">{c.body}</p>
          </li>
        ))}
      </ul>
      <form onSubmit={send} className="space-y-2">
        <textarea className="field" rows={3} aria-label="Write a comment" placeholder="Write a comment"
          value={text} onChange={(e) => setText(e.target.value)} />
        {error && <p role="alert" className="text-sm text-[var(--danger)]">{error}</p>}
        <button className="btn" disabled={busy || !text.trim()}>{busy ? "Sending…" : "Send comment"}</button>
      </form>
    </section>
  );
}
