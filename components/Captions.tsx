"use client";
import { useState } from "react";
import { AutoText } from "./autosave";
import PlatformIcon from "./PlatformIcon";

export const POST_PLATFORMS = ["Facebook", "Instagram", "LinkedIn", "Substack"] as const;
export const REEL_PLATFORMS = ["Facebook", "Instagram", "LinkedIn", "YouTube"] as const;
const LIMITS: Record<string, number> = { Instagram: 2200, LinkedIn: 3000, YouTube: 5000 };

async function copy(text: string) {
  try { await navigator.clipboard.writeText(text); return true; } catch { return false; }
}

function Caption({ platform, body, onSave }: { platform: string; body: string; onSave: (v: string) => Promise<boolean> }) {
  const [text, setText] = useState(body);
  const [note, setNote] = useState("Copy");
  const characters = [...text].length;
  const words = text.trim() ? text.trim().split(/\s+/).length : 0;
  const limit = LIMITS[platform];

  return (
    <div className="space-y-2">
      <AutoText aria-label={`${platform} caption`} value={body} onSave={onSave} onDraft={setText} rows={14}
        placeholder={`Write the ${platform} caption here`} className="!text-[15px] leading-relaxed" />
      <div className="flex items-center justify-between gap-2">
        <p className={`text-xs ${limit && characters > limit ? "font-semibold text-rose-600" : "text-muted"}`}>
          {platform} · {characters.toLocaleString()}{limit ? ` / ${limit.toLocaleString()}` : ""} characters · {words} words
        </p>
        <button className="btn" disabled={!text} onClick={async () => {
          setNote((await copy(text)) ? "Copied ✓" : "Select and copy by hand");
          setTimeout(() => setNote("Copy"), 2000);
        }}>{note}</button>
      </div>
    </div>
  );
}

export default function Captions({ captions, onSave, platforms = POST_PLATFORMS }: {
  captions: { platform: string; body: string }[]; platforms?: readonly string[];
  onSave: (platform: string, body: string) => Promise<boolean>;
}) {
  const [tab, setTab] = useState<string>("Facebook");
  return (
    <section className="rounded-2xl border border-line bg-card p-4">
      <h3 className="mb-2 text-sm font-semibold">Captions</h3>
      <div role="tablist" className="mb-3 grid grid-cols-4 gap-1.5 rounded-2xl border border-line bg-cream p-1.5">
        {platforms.map((p) => {
          const filled = !!captions.find((c) => c.platform === p)?.body;
          return (
            <button key={p} role="tab" aria-selected={tab === p} aria-label={p} title={p} onClick={() => setTab(p)}
              className={`relative grid h-11 place-items-center rounded-xl transition-colors ${tab === p ? "bg-card shadow-md ring-2 ring-[var(--royal)] dark:ring-[#5b7fe0]" : "opacity-70 hover:bg-card/60 hover:opacity-100"}`}>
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
          <Caption platform={p} body={captions.find((c) => c.platform === p)?.body ?? ""} onSave={(v) => onSave(p, v)} />
        </div>
      ))}
    </section>
  );
}
