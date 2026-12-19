// "What changed": the latest 100 actions by anyone, newest first.
"use client";
import { useEffect, useState } from "react";
import { supabase } from "@/lib/supabase";
import { SidePanel } from "./ui";

type Item = { id: number; message: string; created_at: string; post_id: string | null; reel_id: string | null };

function when(iso: string) {
  const d = new Date(iso), mins = Math.round((Date.now() - d.getTime()) / 60000);
  if (mins < 1) return "just now";
  if (mins < 60) return `${mins} min ago`;
  if (mins < 60 * 24) return `${Math.round(mins / 60)} hr ago`;
  return d.toLocaleDateString("en-US", { month: "short", day: "numeric", hour: "numeric", minute: "2-digit" });
}

export default function ActivityFeed({ onClose, onOpenPost, onOpenReel }: {
  onClose: () => void; onOpenPost: (id: string) => void; onOpenReel: (id: string) => void;
}) {
  const [items, setItems] = useState<Item[] | null>(null);
  const [error, setError] = useState(false);

  useEffect(() => {
    supabase!.from("activity").select("id, message, created_at, post_id, reel_id")
      .order("created_at", { ascending: false }).limit(100)
      .then(({ data, error }) => (error ? setError(true) : setItems(data as Item[])));
  }, []);

  return (
    <SidePanel title="Activity" onClose={onClose}>
      {error && <p role="alert" className="text-sm text-[var(--danger)]">The activity couldn't be loaded. Check your connection and try again.</p>}
      {!error && !items && <p className="text-sm text-muted">Loading…</p>}
      {items && !items.length && <p className="text-sm text-muted">Nothing has happened yet.</p>}
      <ul className="divide-y divide-line">
        {items?.map((a) => {
          const open = a.post_id ? () => { onClose(); onOpenPost(a.post_id!); } : a.reel_id ? () => { onClose(); onOpenReel(a.reel_id!); } : null;
          return (
            <li key={a.id} className="py-2.5 text-sm">
              {open ? <button className="text-left hover:underline" onClick={open}>{a.message}</button> : <span>{a.message}</span>}
              <span className="block text-xs text-muted">{when(a.created_at)}</span>
            </li>
          );
        })}
      </ul>
    </SidePanel>
  );
}
