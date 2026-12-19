// Month view. Drag a post or reel to another day to reschedule it.
"use client";
import { useState } from "react";
import { DndContext, DragEndEvent, MouseSensor, TouchSensor, useDraggable, useDroppable, useSensor, useSensors } from "@dnd-kit/core";
import { Post, Reel, bySlot, niceDate, themeStyle, toKey } from "@/lib/types";
import { StatusDot, VideoIcon } from "./ui";

type Props = {
  month: Date; posts: Post[]; reels: Reel[]; canEdit: boolean;
  onOpenPost: (p: Post) => void; onOpenReel: (r: Reel) => void;
  onAdd: (date: string) => void; onMove: (kind: "post" | "reel", id: string, date: string) => void;
};

function Draggable({ id, disabled, children }: { id: string; disabled: boolean; children: React.ReactNode }) {
  const { setNodeRef, listeners, attributes, transform, isDragging } = useDraggable({ id, disabled });
  return (
    <div ref={setNodeRef} {...(disabled ? {} : { ...listeners, ...attributes })}
      style={transform ? { transform: `translate(${transform.x}px, ${transform.y}px)` } : undefined}
      className={isDragging ? "relative z-20 opacity-90 shadow-lg" : ""}>
      {children}
    </div>
  );
}

function Day({ date, inMonth, isToday, isSelected, children, onClick }: {
  date: string; inMonth: boolean; isToday: boolean; isSelected: boolean; children: React.ReactNode; onClick: () => void;
}) {
  const { setNodeRef, isOver } = useDroppable({ id: date });
  return (
    <div ref={setNodeRef} onClick={onClick} data-date={date}
      className={`group min-h-[3.25rem] min-w-0 cursor-pointer rounded-xl border p-1 shadow-[0_1px_0_rgba(16,36,77,0.04)] transition-colors sm:min-h-32 sm:p-2
        ${isOver ? "border-[var(--primary)] bg-gold/60" : isToday ? "border-flame bg-[var(--today)]" : isSelected ? "border-line bg-card max-sm:border-[var(--primary)] max-sm:ring-1 max-sm:ring-[var(--primary)]" : "border-line bg-card hover:border-muted"} ${inMonth ? "" : "opacity-50"}`}>
      <div className="mb-1 flex items-center justify-between">
        <button aria-label={`Open ${niceDate(date)}`}
          className={`grid h-6 w-6 place-items-center rounded-full text-xs font-semibold ${isToday ? "bg-[var(--gold-bright)] text-[#10244d]" : "text-muted"}`}>
          {Number(date.slice(8))}
        </button>
      </div>
      {children}
    </div>
  );
}

export default function Calendar({ month, posts, reels, canEdit, onOpenPost, onOpenReel, onAdd, onMove }: Props) {
  const today = toKey(new Date());
  const [selected, setSelected] = useState(today);

  // Short movement = click; longer movement (or press and hold on touch) = drag.
  const sensors = useSensors(
    useSensor(MouseSensor, { activationConstraint: { distance: 6 } }),
    useSensor(TouchSensor, { activationConstraint: { delay: 250, tolerance: 6 } }),
  );

  // Six weeks at most, starting on the Sunday before the 1st.
  const first = new Date(month.getFullYear(), month.getMonth(), 1);
  const length = new Date(month.getFullYear(), month.getMonth() + 1, 0).getDate();
  const cells = Math.ceil((first.getDay() + length) / 7) * 7;
  const days = Array.from({ length: cells }, (_, i) =>
    new Date(month.getFullYear(), month.getMonth(), 1 - first.getDay() + i));

  const postsOn = (d: string) => posts.filter((p) => p.post_date === d).sort(bySlot);
  const reelsOn = (d: string) => reels.filter((r) => r.planned_date === d);

  function drop(e: DragEndEvent) {
    if (!e.over) return;
    const [kind, id] = String(e.active.id).split(":") as ["post" | "reel", string];
    onMove(kind, id, String(e.over.id));
  }

  const chip = (p: Post) => (
    <button onClick={(e) => { e.stopPropagation(); onOpenPost(p); }}
      title={`Post ${p.post_number} · ${p.time_slot} · ${p.theme ?? "No theme"} · ${p.status}`}
      className={`chip ${themeStyle(p.theme).family} flex w-full items-center gap-1.5 rounded-lg px-2 py-1 text-left text-xs font-medium`}>
      <StatusDot status={p.status} />
      <span className="truncate">{p.opening_line || `Post ${p.post_number}`}</span>
      {p.approval === "Approved" && <span className="ml-auto font-bold" aria-label="Approved">✓</span>}
    </button>
  );
  const reelChip = (r: Reel) => (
    <button onClick={(e) => { e.stopPropagation(); onOpenReel(r); }} title={`Reel: ${r.title}`}
      className="flex w-full items-center gap-1.5 rounded-lg border border-dashed border-muted bg-card px-2 py-1 text-left text-xs font-medium">
      <span className="text-[var(--primary)] dark:text-[var(--flame)]"><VideoIcon /></span><span className="truncate">{r.title}</span>
    </button>
  );

  return (
    <DndContext id="calendar" sensors={sensors} onDragEnd={drop}>
      <div className="grid grid-cols-7 gap-1 text-center text-[0.7rem] font-semibold uppercase tracking-wide text-muted sm:gap-2 sm:text-xs">
        {["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"].map((d) => <div key={d}>{d}</div>)}
      </div>
      <div className="mt-2 grid grid-cols-7 gap-1 sm:gap-2">
        {days.map((day) => {
          const key = toKey(day);
          const inMonth = day.getMonth() === month.getMonth();
          return (
            <Day key={key} date={key} inMonth={inMonth} isToday={key === today} isSelected={key === selected}
              onClick={() => { setSelected(key); document.getElementById("day-list")?.scrollIntoView({ behavior: "smooth", block: "nearest" }); }}>
              {/* Wider screens: titled chips */}
              <div className="hidden space-y-1 sm:block">
                {postsOn(key).map((p) => <Draggable key={p.id} id={`post:${p.id}`} disabled={!canEdit}>{chip(p)}</Draggable>)}
                {reelsOn(key).map((r) => <Draggable key={r.id} id={`reel:${r.id}`} disabled={!canEdit}>{reelChip(r)}</Draggable>)}
                {canEdit && (
                  <button onClick={(e) => { e.stopPropagation(); onAdd(key); }}
                    className="w-full rounded-lg border border-dashed border-transparent py-0.5 text-xs text-muted opacity-0 hover:border-muted hover:bg-gold/50 focus:opacity-100 group-hover:opacity-100">+ Add</button>
                )}
              </div>
              {/* Phones: coloured marks; the day's posts are listed under the calendar */}
              <div className="flex flex-wrap justify-center gap-0.5 sm:hidden">
                {postsOn(key).map((p) => <span key={p.id} className={`bar ${themeStyle(p.theme).family} h-2.5 w-2.5 rounded-full ring-1 ring-black/10 dark:ring-white/20`} />)}
                {reelsOn(key).map((r) => <span key={r.id} className="text-[var(--primary)] dark:text-[var(--flame)]"><VideoIcon className="h-3 w-3" /></span>)}
              </div>
            </Day>
          );
        })}
      </div>

      <section id="day-list" className="mt-4 space-y-2 rounded-2xl border border-line bg-card p-3 shadow-sm sm:hidden">
        <div className="flex items-center justify-between">
          <h3 className="font-semibold">{niceDate(selected)}</h3>
          {canEdit && <button className="btn" onClick={() => onAdd(selected)}>+ Add</button>}
        </div>
        {postsOn(selected).map((p) => <div key={p.id}>{chip(p)}</div>)}
        {reelsOn(selected).map((r) => <div key={r.id}>{reelChip(r)}</div>)}
        {!postsOn(selected).length && !reelsOn(selected).length && <p className="text-sm text-muted">Nothing planned for this day yet.</p>}
      </section>
    </DndContext>
  );
}
