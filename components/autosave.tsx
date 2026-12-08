// Saves a text box by itself: shortly after you stop typing, when you leave
// the box, and when the editor closes.
"use client";
import { useEffect, useRef, useState } from "react";

export type SaveState = "idle" | "saving" | "saved" | "error";
export type Save = () => PromiseLike<{ error: unknown; data: unknown }>;

/** Runs saves one after another and keeps track of the "Saved" indicator. */
export function useSaver(onSaved: () => void) {
  const [state, setState] = useState<SaveState>("idle");
  const queue = useRef<Promise<unknown>>(Promise.resolve());
  const waiting = useRef(0);
  const failed = useRef(new Set<string>());

  function save(name: string, run: Save): Promise<boolean> {
    waiting.current++;
    setState("saving");
    const result = queue.current.then(async () => {
      let ok = false;
      try {
        const { error, data } = await run();
        // No rows back means the database refused the change.
        ok = !error && Array.isArray(data) && data.length > 0;
      } catch {}
      if (ok) failed.current.delete(name); else failed.current.add(name);
      if (--waiting.current === 0) setState(failed.current.size ? "error" : "saved");
      if (ok) onSaved();
      return ok;
    });
    queue.current = result;
    return result;
  }
  const unsaved = () => waiting.current > 0 || failed.current.size > 0;
  return { state, save, unsaved };
}

export function AutoText({ value, onSave, multiline = true, onDraft, ...props }: {
  value: string; onSave: (v: string) => Promise<boolean>; multiline?: boolean; onDraft?: (v: string) => void;
  rows?: number; placeholder?: string; className?: string; "aria-label": string; list?: string;
}) {
  const [draft, setDraft] = useState(value);
  const latest = useRef(value);   // what is in the box
  const saved = useRef(value);    // what we last sent to the database
  const sending = useRef(0);      // saves still on their way
  const timer = useRef<ReturnType<typeof setTimeout>>(undefined);
  const saveRef = useRef(onSave);
  saveRef.current = onSave;

  const show = (v: string) => { latest.current = v; setDraft(v); onDraft?.(v); };

  async function flush() {
    clearTimeout(timer.current);
    const v = latest.current;
    if (v === saved.current) return;
    const before = saved.current;
    saved.current = v;
    sending.current++;
    const ok = await saveRef.current(v);
    sending.current--;
    if (!ok && saved.current === v) saved.current = before; // try again later
  }

  // Take in changes made elsewhere, but never overwrite something being typed.
  useEffect(() => {
    if (sending.current === 0 && latest.current === saved.current) { saved.current = value; show(value); }
  }, [value]); // eslint-disable-line react-hooks/exhaustive-deps

  useEffect(() => () => { flush(); }, []); // eslint-disable-line react-hooks/exhaustive-deps

  const shared = {
    ...props, value: draft,
    className: `field ${props.className ?? ""}`,
    onBlur: () => { flush(); },
    onChange: (e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement>) => {
      show(e.target.value);
      clearTimeout(timer.current);
      timer.current = setTimeout(flush, 800);
    },
  };
  return multiline ? <textarea {...shared} /> : <input {...shared} />;
}
