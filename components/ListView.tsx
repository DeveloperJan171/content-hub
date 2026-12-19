// A queue of posts grouped by date, with filters and search.
"use client";
import { useState } from "react";
import { APPROVALS, FORMATS, PATHWAYS, Post, Reel, STATUSES, THEMES, bySlot, niceDate, themeStyle } from "@/lib/types";
import { ApprovalBadge, StatusDot, ThemeTag, VideoIcon } from "./ui";

const FILTERS = [
  ["status", "Status", STATUSES], ["theme", "Theme", THEMES], ["format", "Format", FORMATS],
  ["pathway", "Pathway", PATHWAYS], ["approval", "Approval", APPROVALS],
] as const;

export default function ListView({ posts, reels, onOpenPost, onOpenReel }: {
  posts: Post[]; reels: Reel[]; onOpenPost: (p: Post) => void; onOpenReel: (r: Reel) => void;
}) {
  const [filters, setFilters] = useState<Record<string, string>>({});
  const [search, setSearch] = useState("");
  const words = search.trim().toLowerCase();
  const filtering = Object.values(filters).some(Boolean);

  const shown = posts.filter((p) =>
    FILTERS.every(([key]) => !filters[key] || p[key] === filters[key]) &&
    (!words || [`post ${p.post_number}`, p.opening_line, p.direction, p.call_to_action,
      ...p.captions.map((c) => c.body)].join(" ").toLowerCase().includes(words)));
  // Reels have no status or theme, so any filter hides them.
  const shownReels = filtering ? [] : reels.filter((r) => r.planned_date && r.title.toLowerCase().includes(words));

  const dates = [...new Set([...shown.map((p) => p.post_date), ...shownReels.map((r) => r.planned_date!)])].sort();

  return (
    <div className="mx-auto max-w-3xl">
      <input className="field" type="search" placeholder="Search posts, captions and reels" value={search}
        onChange={(e) => setSearch(e.target.value)} />
      <div className="mt-2 grid grid-cols-2 gap-2 sm:grid-cols-5">
        {FILTERS.map(([key, label, options]) => (
          <select key={key} aria-label={label} className="field !text-sm" value={filters[key] ?? ""}
            onChange={(e) => setFilters({ ...filters, [key]: e.target.value })}>
            <option value="">{label}: all</option>
            {options.map((o) => <option key={o}>{o}</option>)}
          </select>
        ))}
      </div>
      <p className="mt-3 text-sm text-muted">
        {shown.length} {shown.length === 1 ? "post" : "posts"}{shownReels.length > 0 && ` · ${shownReels.length} reels`}
        {(filtering || words) && (
          <button className="ml-3 underline" onClick={() => { setFilters({}); setSearch(""); }}>Clear</button>)}
      </p>

      {!dates.length && (
        <div className="mt-6 rounded-2xl border border-dashed border-line p-10 text-center">
          <p className="font-medium">Nothing matches that</p>
          <p className="text-sm text-muted">Try another word, or press Clear to see everything.</p>
        </div>
      )}

      {dates.map((date) => (
        <section key={date} className="mt-6">
          <h3 className="mb-2 text-sm font-semibold text-muted">{niceDate(date)}</h3>
          <div className="space-y-2">
            {shown.filter((p) => p.post_date === date).sort(bySlot).map((p) => (
              <button key={p.id} onClick={() => onOpenPost(p)}
                className="flex w-full overflow-hidden rounded-2xl border border-line bg-card text-left hover:shadow-md">
                <span className={`w-1.5 shrink-0 bar ${themeStyle(p.theme).family}`} />
                <span className="block min-w-0 flex-1 p-4">
                  <span className="block text-xs text-muted">{p.time_slot} · Post {p.post_number}{p.format && ` · ${p.format}`}</span>
                  <span className="mt-1 block font-medium">{p.opening_line || "No opening line yet"}</span>
                  <span className="mt-2 flex flex-wrap items-center gap-2">
                    <ThemeTag theme={p.theme} />
                    <span className="flex items-center gap-1.5 text-xs"><StatusDot status={p.status} />{p.status}</span>
                    {!(p.status === "Posted" && p.approval === "Pending") && <ApprovalBadge approval={p.approval} />}
                  </span>
                </span>
              </button>
            ))}
            {shownReels.filter((r) => r.planned_date === date).map((r) => (
              <button key={r.id} onClick={() => onOpenReel(r)}
                className="flex w-full items-center gap-3 rounded-2xl border border-line bg-card p-4 text-left hover:shadow-md">
                <VideoIcon className="h-5 w-5" /><span className="font-medium">{r.title}</span>
                <span className="ml-auto text-xs text-muted">Reel</span>
              </button>
            ))}
          </div>
        </section>
      ))}
    </div>
  );
}
