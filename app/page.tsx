// The main screen: loads the data and switches between Calendar and List.
"use client";
import { useCallback, useEffect, useRef, useState } from "react";
import type { Session } from "@supabase/supabase-js";
import { supabase } from "@/lib/supabase";
import { Post, Reel, THEMES, THEME_STYLE, STATUSES, toKey } from "@/lib/types";
import Calendar from "@/components/Calendar";
import ListView from "@/components/ListView";
import SignIn from "@/components/SignIn";
import PostEditor from "@/components/PostEditor";
import { AddPanel, ReelPreview } from "@/components/Panels";
import { Flame, StatusDot } from "@/components/ui";

const Message = ({ children }: { children: React.ReactNode }) => (
  <main className="grid min-h-screen place-items-center p-6 text-center"><div className="max-w-md space-y-3">{children}</div></main>
);

export default function Home() {
  const [session, setSession] = useState<Session | null | undefined>(undefined);

  useEffect(() => {
    if (!supabase) return;
    const { data } = supabase.auth.onAuthStateChange((_event, s) => setSession(s));
    return () => data.subscription.unsubscribe();
  }, []);

  if (!supabase) return <Message><p>Content Hub isn't connected to its database yet. Add the two Supabase values in Vercel, then redeploy.</p></Message>;
  if (session === undefined) return <Message><p className="text-muted">Loading…</p></Message>;
  return session ? <Hub key={session.user.id} /> : <SignIn />;
}

function Hub() {
  const [role, setRole] = useState<string | null | undefined>(undefined);
  const [posts, setPosts] = useState<Post[]>([]);
  const [reels, setReels] = useState<Reel[]>([]);
  const [error, setError] = useState("");
  const [view, setView] = useState<"calendar" | "list">("calendar");
  const [month, setMonth] = useState(() => new Date(new Date().getFullYear(), new Date().getMonth(), 1));
  const [openPost, setOpenPost] = useState<string | null>(null);
  const [openReel, setOpenReel] = useState<string | null>(null);
  const [adding, setAdding] = useState<string | null>(null);
  const canEdit = role === "admin";

  const latestLoad = useRef(0);

  const load = useCallback(async () => {
    const mine = ++latestLoad.current;
    const db = supabase!;
    const [r, p, v] = await Promise.all([
      db.rpc("my_role"),
      db.from("posts").select("*, captions(platform, body), materials(id, label, url, file_path, position)"),
      db.from("reels").select("*"),
    ]);
    if (mine !== latestLoad.current) return; // a newer load is on its way
    if (r.error || p.error || v.error) return setError("We couldn't load your content. Check your connection and refresh.");
    setError("");
    setRole(r.data);
    setPosts(p.data as Post[]);
    setReels(v.data as Reel[]);
  }, []);

  // Load now, and again whenever you come back to this tab. (Live updates arrive in step 4.)
  useEffect(() => {
    load();
    window.addEventListener("focus", load);
    return () => window.removeEventListener("focus", load);
  }, [load]);

  async function move(kind: "post" | "reel", id: string, date: string) {
    const column = kind === "post" ? "post_date" : "planned_date";
    // Show the new date straight away, then save it.
    if (kind === "post") setPosts((all) => all.map((p) => (p.id === id ? { ...p, post_date: date } : p)));
    else setReels((all) => all.map((r) => (r.id === id ? { ...r, planned_date: date } : r)));
    const { data, error } = await supabase!.from(kind === "post" ? "posts" : "reels")
      .update({ [column]: date }).eq("id", id).select("id");
    if (error || !data?.length) { await load(); setError("That move couldn't be saved, so it was put back."); }
  }

  function toggleTheme() {
    const dark = document.documentElement.classList.toggle("dark");
    try { localStorage.setItem("theme", dark ? "dark" : "light"); } catch {}
  }

  const signOut = () => supabase!.auth.signOut();

  if (role === undefined) return <Message><p className="text-muted">{error || "Loading your content…"}</p></Message>;
  if (role === null) return (
    <Message><p>You're signed in, but this account hasn't been given access yet. Run the "add me" step in the setup guide.</p>
      <button className="btn" onClick={signOut}>Sign out</button></Message>
  );

  const post = posts.find((p) => p.id === openPost);
  const reel = reels.find((r) => r.id === openReel);
  const shift = (n: number) => setMonth(new Date(month.getFullYear(), month.getMonth() + n, 1));
  const today = toKey(new Date());

  return (
    <div className="mx-auto max-w-7xl p-3 sm:p-6">
      <header className="flex flex-wrap items-center gap-3">
        <Flame className="h-8 w-8" />
        <div className="mr-auto"><h1 className="text-lg font-semibold leading-tight">Content Hub</h1>
          <p className="text-xs text-muted">Keys On Fire Publishing</p></div>
        <nav className="flex rounded-xl border border-line bg-card p-1">
          {(["calendar", "list"] as const).map((v) => (
            <button key={v} onClick={() => setView(v)} aria-pressed={view === v}
              className={`rounded-lg px-3 py-1 text-sm font-medium capitalize ${view === v ? "bg-gold" : "text-muted"}`}>{v}</button>
          ))}
        </nav>
        {canEdit && <button className="btn btn-primary" onClick={() => setAdding(today)}>+ Add</button>}
        <button className="btn" onClick={toggleTheme} aria-label="Switch light or dark">◐</button>
        <button className="btn" onClick={signOut}>Sign out</button>
      </header>

      {error && <p role="alert" className="mt-4 rounded-xl bg-rose-100 p-3 text-sm text-rose-900">{error}</p>}

      <main className="mt-6">
        {view === "calendar" ? (
          <>
            <div className="mb-3 flex items-center gap-2">
              <h2 className="mr-auto text-2xl font-semibold">{month.toLocaleDateString("en-US", { month: "long", year: "numeric" })}</h2>
              <button className="btn" onClick={() => shift(-1)} aria-label="Previous month">‹</button>
              <button className="btn" onClick={() => setMonth(new Date(new Date().getFullYear(), new Date().getMonth(), 1))}>Today</button>
              <button className="btn" onClick={() => shift(1)} aria-label="Next month">›</button>
            </div>
            <Calendar month={month} posts={posts} reels={reels} canEdit={canEdit} onMove={move} onAdd={setAdding}
              onOpenPost={(p) => setOpenPost(p.id)} onOpenReel={(r) => setOpenReel(r.id)} />
            <footer className="mt-4 flex flex-wrap gap-x-4 gap-y-2 text-xs text-muted">
              {THEMES.map((t) => <span key={t} className="flex items-center gap-1.5"><span className={`h-3 w-3 rounded ${THEME_STYLE[t].bar}`} />{t}</span>)}
              {STATUSES.map((s) => <span key={s} className="flex items-center gap-1.5"><StatusDot status={s} />{s}</span>)}
              <span>✓ Approved</span>
            </footer>
          </>
        ) : (
          <ListView posts={posts} reels={reels} onOpenPost={(p) => setOpenPost(p.id)} onOpenReel={(r) => setOpenReel(r.id)} />
        )}
      </main>

      {post && <PostEditor key={post.id} post={post} canEdit={canEdit} onClose={() => setOpenPost(null)} onChanged={load} />}
      {reel && <ReelPreview reel={reel} onClose={() => setOpenReel(null)} />}
      {adding && <AddPanel date={adding} onClose={() => setAdding(null)} onSaved={load} />}
    </div>
  );
}
