// Side panels for a reel and for the "Add" form.
"use client";
import { useState } from "react";
import { FORMATS, Reel, SLOTS, THEMES, niceDate } from "@/lib/types";
import { supabase } from "@/lib/supabase";
import { SidePanel } from "./ui";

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
