"use client";
import { useState } from "react";
import { supabase } from "@/lib/supabase";
import { Flame } from "./ui";

export default function SignIn() {
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [message, setMessage] = useState("");
  const [busy, setBusy] = useState(false);

  async function submit(e: React.FormEvent) {
    e.preventDefault();
    setBusy(true);
    const { error } = await supabase!.auth.signInWithPassword({ email, password });
    setBusy(false);
    setMessage(error ? "That email or password didn't work. Please try again." : "");
  }

  return (
    <main className="grid min-h-screen place-items-center p-4">
      <form onSubmit={submit} className="w-full max-w-sm space-y-4 rounded-2xl border border-line bg-card p-7">
        <div className="flex items-center gap-2">
          <Flame className="h-8 w-8" />
          <div><h1 className="text-lg font-semibold">Content Hub</h1>
            <p className="text-sm text-muted">Keys On Fire Publishing</p></div>
        </div>
        <label className="block text-sm font-medium">Email
          <input className="field mt-1" type="email" required value={email} onChange={(e) => setEmail(e.target.value)} />
        </label>
        <label className="block text-sm font-medium">Password
          <input className="field mt-1" type="password" required value={password} onChange={(e) => setPassword(e.target.value)} />
        </label>
        {message && <p className="text-sm text-rose-600">{message}</p>}
        <button className="btn btn-primary w-full" disabled={busy}>{busy ? "Signing in…" : "Sign in"}</button>
      </form>
    </main>
  );
}
