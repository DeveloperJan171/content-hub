// Board view: one column per status. The admin can move a card with its "Move to" box.
"use client";
import { useState } from "react";
import { DndContext, DragEndEvent, DragOverlay, DragStartEvent, MouseSensor, TouchSensor, useDraggable, useDroppable, useSensor, useSensors } from "@dnd-kit/core";
import { Post, Reel, STATUSES, bySlot, niceDate, themeStyle } from "@/lib/types";
import { ApprovalBadge, StatusDot, ThemeTag, VideoIcon } from "./ui";

type Kind = "post" | "reel";

function Card({ id, disabled, children }: { id: string; disabled: boolean; children: React.ReactNode }) {
  const { setNodeRef, listeners, attributes, isDragging } = useDraggable({ id, disabled });
  return (
    <div ref={setNodeRef} {...(disabled ? {} : { ...listeners, ...attributes })}
      className={`overflow-hidden rounded-xl border border-line bg-card ${isDragging ? "opacity-40" : ""}`}>{children}</div>
  );
}

function Column({ status, children }: { status: string; children: React.ReactNode }) {
  const { setNodeRef, isOver } = useDroppable({ id: status });
  return (
    <section ref={setNodeRef} aria-label={status} className={`rounded-2xl border p-2 ${isOver ? "border-flame bg-gold/70" : "border-line bg-gold/40"}`}>{children}</section>
  );
}

/** The counts row shown above every view. */
export function StatusStrip({ posts, reels }: { posts: Post[]; reels: Reel[] }) {
  const all = [...posts, ...reels];
  const waiting = all.filter((x) => x.approval === "Pending" && x.status !== "Not Started").length;
  const changes = all.filter((x) => x.approval === "Changes requested").length;
  return (
    <ul className="mb-4 grid grid-cols-2 gap-2 sm:grid-cols-3 lg:grid-cols-6" aria-label="Content status counts">
      {STATUSES.map((s) => (
        <li key={s} className="rounded-xl border border-line bg-card px-3 py-2">
          <span className="flex items-center gap-1.5 text-xs text-muted"><StatusDot status={s} />{s}</span>
          <span className="text-xl font-semibold">{all.filter((x) => x.status === s).length}</span>
        </li>
      ))}
      <li className="rounded-xl border border-line bg-card px-3 py-2">
        <span className="text-xs text-muted">Awaiting approval</span>
        <span className="block text-xl font-semibold">{waiting}</span>
      </li>
      <li className="rounded-xl border border-line bg-card px-3 py-2">
        <span className="text-xs text-muted">Changes requested</span>
        <span className="block text-xl font-semibold">{changes}</span>
      </li>
    </ul>
  );
}

export default function Board({ posts, reels, canEdit, onOpenPost, onOpenReel, onStatus }: {
  posts: Post[]; reels: Reel[]; canEdit: boolean;
  onOpenPost: (p: Post) => void; onOpenReel: (r: Reel) => void;
  onStatus: (kind: Kind, id: string, status: string) => void;
}) {
  const [dragging, setDragging] = useState<string | null>(null);
  const sensors = useSensors(
    useSensor(MouseSensor, { activationConstraint: { distance: 6 } }),
    useSensor(TouchSensor, { activationConstraint: { delay: 250, tolerance: 6 } }),
  );
  const titleOf = (id: string) => {
    const [kind, key] = id.split(":");
    return kind === "post" ? posts.find((p) => p.id === key)?.opening_line || "Post" : reels.find((r) => r.id === key)?.title ?? "Reel";
  };
  function drop(e: DragEndEvent) {
    setDragging(null);
    if (!e.over) return;
    const [kind, id] = String(e.active.id).split(":") as [Kind, string];
    const status = String(e.over.id);
    const current = kind === "post" ? posts.find((p) => p.id === id)?.status : reels.find((r) => r.id === id)?.status;
    if (STATUSES.includes(status as never) && status !== current) onStatus(kind, id, status);
  }

  return (
    <DndContext id="board" sensors={sensors} onDragStart={(e: DragStartEvent) => setDragging(String(e.active.id))} onDragCancel={() => setDragging(null)} onDragEnd={drop}>
    <div className="grid gap-3 md:grid-cols-2 xl:grid-cols-4">
      {STATUSES.map((status) => {
        const ps = posts.filter((p) => p.status === status).sort((a, b) => a.post_date.localeCompare(b.post_date) || bySlot(a, b));
        const rs = reels.filter((r) => r.status === status).sort((a, b) => (a.planned_date ?? "9").localeCompare(b.planned_date ?? "9"));
        return (
          <Column key={status} status={status}>
            <h3 className="flex items-center gap-2 px-2 py-1 text-sm font-semibold">
              <StatusDot status={status} />{status}<span className="ml-auto text-xs font-normal text-muted">{ps.length + rs.length}</span>
            </h3>
            <div className="max-h-[70vh] space-y-2 overflow-y-auto p-1">
              {ps.map((p) => (
                <Card key={p.id} id={`post:${p.id}`} disabled={!canEdit}>
                  <button onClick={() => onOpenPost(p)} className="flex w-full text-left hover:bg-gold/30">
                    <span className={`w-1.5 shrink-0 ${themeStyle(p.theme).bar}`} />
                    <span className="block min-w-0 flex-1 p-3">
                      <span className="block text-xs text-muted">{niceDate(p.post_date)} · {p.time_slot} · Post {p.post_number}</span>
                      <span className="mt-1 block text-sm font-medium">{p.opening_line || "No opening line yet"}</span>
                      <span className="mt-2 flex flex-wrap items-center gap-1.5"><ThemeTag theme={p.theme} /><ApprovalBadge approval={p.approval} /></span>
                    </span>
                  </button>
                  {canEdit && <MoveTo value={p.status} label={`Move Post ${p.post_number} to`} onChange={(s) => onStatus("post", p.id, s)} />}
                </Card>
              ))}
              {rs.map((r) => (
                <Card key={r.id} id={`reel:${r.id}`} disabled={!canEdit}>
                  <button onClick={() => onOpenReel(r)} className="block w-full p-3 text-left hover:bg-gold/30">
                    <span className="flex items-center gap-1.5 text-xs text-muted"><VideoIcon className="h-4 w-4" />Reel{r.planned_date && ` · ${niceDate(r.planned_date)}`}</span>
                    <span className="mt-1 block text-sm font-medium">{r.title}</span>
                    <span className="mt-2 block"><ApprovalBadge approval={r.approval} /></span>
                  </button>
                  {canEdit && <MoveTo value={r.status} label={`Move reel ${r.title} to`} onChange={(s) => onStatus("reel", r.id, s)} />}
                </Card>
              ))}
              {!ps.length && !rs.length && <p className="p-3 text-center text-xs text-muted">Nothing here</p>}
            </div>
          </Column>
        );
      })}
    </div>
    <DragOverlay>{dragging && <div className="rounded-xl border border-flame bg-card p-3 text-sm font-medium shadow-lg">{titleOf(dragging)}</div>}</DragOverlay>
    </DndContext>
  );
}

const MoveTo = ({ value, label, onChange }: { value: string; label: string; onChange: (s: string) => void }) => (
  <label className="flex items-center gap-2 border-t border-line px-3 py-1.5 text-xs text-muted">Move to
    <select aria-label={label} className="field !w-auto !py-1 text-ink" value={value} onChange={(e) => onChange(e.target.value)}>
      {STATUSES.map((s) => <option key={s}>{s}</option>)}
    </select>
  </label>
);
