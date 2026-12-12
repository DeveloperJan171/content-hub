// A pop-up to look at a picture or play a video without leaving the page.
"use client";
import { useEffect, useState } from "react";
import { createPortal } from "react-dom";

export type PreviewSource =
  | { kind: "image"; src: string }
  | { kind: "video"; src: string }
  | { kind: "frame"; src: string; tall?: boolean };

export const IMAGE_FILE = /\.(png|jpe?g|gif|webp|avif)$/i;
export const VIDEO_FILE = /\.(mp4|mov|m4v|webm|ogv)$/i;

/** The Google Drive file number inside a Drive link, if it is one. */
export function driveId(url: string | null | undefined) {
  if (!url) return null;
  return url.match(/drive\.google\.com\/(?:file\/d\/|open\?id=|uc\?(?:[^#]*&)?id=)([\w-]+)/)?.[1] ?? null;
}

/** How a link can be shown in the pop-up, or null when it can only be opened in its own tab. */
export function previewFor(url: string | null | undefined): PreviewSource | null {
  if (!url) return null;
  let u: URL;
  try { u = new URL(url); } catch { return null; }
  const host = u.hostname.replace(/^www\./, "");

  const drive = driveId(url);
  if (drive) return { kind: "frame", src: `https://drive.google.com/file/d/${drive}/preview`, tall: true };

  let yt: string | null = null;
  if (host === "youtu.be") yt = u.pathname.slice(1);
  else if (host.endsWith("youtube.com")) yt = u.searchParams.get("v") ?? u.pathname.match(/^\/(?:shorts|embed|live)\/([\w-]+)/)?.[1] ?? null;
  if (yt) return { kind: "frame", src: `https://www.youtube.com/embed/${yt.split("?")[0]}?rel=0` };

  const vimeo = host.endsWith("vimeo.com") ? u.pathname.match(/\/(\d+)/)?.[1] : null;
  if (vimeo) return { kind: "frame", src: `https://player.vimeo.com/video/${vimeo}` };

  // Dropbox share links become direct links when "raw" is asked for.
  let direct = u;
  if (host.endsWith("dropbox.com")) {
    direct = new URL(url);
    direct.searchParams.delete("dl");
    direct.searchParams.set("raw", "1");
  }
  if (IMAGE_FILE.test(direct.pathname)) return { kind: "image", src: direct.toString() };
  if (VIDEO_FILE.test(direct.pathname)) return { kind: "video", src: direct.toString() };
  return null;
}

export default function PreviewModal({ title, source, openUrl, onClose }: {
  title: string; source: PreviewSource; openUrl?: string | null; onClose: () => void;
}) {
  const [failed, setFailed] = useState(false);

  // Escape closes only this pop-up, not the panel behind it.
  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if (e.key !== "Escape") return;
      e.stopImmediatePropagation();
      onClose();
    };
    window.addEventListener("keydown", onKey, true);
    return () => window.removeEventListener("keydown", onKey, true);
  }, [onClose]);

  const body = failed
    ? <p className="grid h-60 place-items-center px-6 text-center text-sm text-white/80">This can't be shown here. Use “Open in a new tab” instead.</p>
    : source.kind === "image"
      // eslint-disable-next-line @next/next/no-img-element
      ? <img src={source.src} alt={title} referrerPolicy="no-referrer" onError={() => setFailed(true)} className="mx-auto max-h-[78vh] w-auto max-w-full object-contain" />
      : source.kind === "video"
        ? <video src={source.src} controls autoPlay playsInline onError={() => setFailed(true)} className="mx-auto max-h-[78vh] w-full bg-black" />
        : <iframe src={source.src} title={title} allow="autoplay; fullscreen; picture-in-picture" allowFullScreen
            className={`w-full border-0 bg-black ${source.tall ? "h-[78vh]" : "aspect-video"}`} />;

  return createPortal(
    <div className="fixed inset-0 z-[60] flex items-center justify-center bg-black/80 p-3 sm:p-6" onClick={onClose}>
      <div role="dialog" aria-modal="true" aria-label={`Preview: ${title}`} onClick={(e) => e.stopPropagation()}
        className="w-full max-w-5xl overflow-hidden rounded-2xl bg-[#0b1736] shadow-2xl">
        <header className="flex items-center gap-3 px-4 py-3 text-white">
          <h2 className="mr-auto truncate text-sm font-semibold">{title}</h2>
          {openUrl && <a href={openUrl} target="_blank" rel="noreferrer" className="text-sm underline">Open in a new tab</a>}
          <button className="rounded-lg bg-white/15 px-3 py-1.5 text-sm font-medium text-white hover:bg-white/25" onClick={onClose}>Close</button>
        </header>
        <div className="bg-black">{body}</div>
        {source.kind === "frame" && (
          <p className="px-4 py-2 text-xs text-white/70">Nothing showing? The file may not be shared with you yet. “Open in a new tab” will ask you to sign in.</p>
        )}
      </div>
    </div>,
    document.body,
  );
}
