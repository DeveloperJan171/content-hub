// The password box behind the "Editing" switch.
"use client";
import { useState } from "react";
import { ADMIN_EMAIL, adminDb } from "@/lib/supabase";

export default function PasswordForm() {
  const [email, setEmail] = useState(ADMIN_EMAIL);
  const [password, setPassword] = useState("");
  const [message, setMessage] = useState("");
  const [busy, setBusy] = useState(false);

  async function submit(e: React.FormEvent) {
    e.preventDefault();
    setBusy(true);
    const { error } = await adminDb!.auth.signInWithPassword({ email, password });
    setBusy(false);
    setMessage(error ? "That password didn't work. Please try again." : "");
  }

  return (
    <form onSubmit={submit} className="space-y-3 text-left">
      {!ADMIN_EMAIL && (
        <label className="block text-sm font-medium">Email
          <input className="field mt-1" type="email" required value={email} onChange={(e) => setEmail(e.target.value)} />
        </label>
      )}
      <label className="block text-sm font-medium">Admin password
        <input className="field mt-1" type="password" required autoFocus autoComplete="current-password"
          value={password} onChange={(e) => setPassword(e.target.value)} />
      </label>
      {message && <p className="text-sm text-[var(--danger)]">{message}</p>}
      <button className="btn btn-primary w-full" disabled={busy}>{busy ? "Checking…" : "Turn on editing"}</button>
    </form>
  );
}
