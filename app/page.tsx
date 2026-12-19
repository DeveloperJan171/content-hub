// The main screen: loads the data and switches between Calendar and List.
"use client";
import { useCallback, useEffect, useRef, useState } from "react";
import type { Session } from "@supabase/supabase-js";
import { CLIENT_EMAIL, adminDb, linkDb, supabase, setConnection } from "@/lib/supabase";
import { Post, Reel, STATUSES, toKey } from "@/lib/types";
import Calendar from "@/components/Calendar";
import ListView from "@/components/ListView";
import PasswordForm from "@/components/SignIn";
import PostEditor from "@/components/PostEditor";
import { AddPanel } from "@/components/Panels";
import ReelEditor from "@/components/ReelEditor";
import Board, { StatusStrip } from "@/components/Board";
import ActivityFeed from "@/components/ActivityFeed";
import DataMenu from "@/components/DataMenu";
import ImportPanel from "@/components/ImportPanel";
import { Legend, Logo, SidePanel, ThemeToggle } from "@/components/ui";
import AppHeader from "@/components/AppHeader";
import BottomNav from "@/components/BottomNav";

const Message = ({ children }: { children: React.ReactNode }) => (
  <main className="grid min-h-screen place-items-center p-6 text-center">
    <div className="fixed right-4 top-4"><ThemeToggle /></div>
    <div className="flex max-w-md flex-col items-center space-y-3">{children}</div>
  </main>
);

export default function Home() {
  const [admin, setAdmin] = useState<Session | null | undefined>(undefined);
  const [link, setLink] = useState<Session | null | undefined>(undefined);
  const [badLink, setBadLink] = useState(false);

  useEffect(() => {
    if (!adminDb || !linkDb) return;
    const a = adminDb.auth.onAuthStateChange((_e, s) => setAdmin(s));

    // A private link looks like  https://your-site/#key=...
    // The part after # never leaves the browser except to sign in.
    let unsubscribe = () => {};
    (async () => {
      const key = new URLSearchParams(window.location.hash.slice(1)).get("key");
      if (key) {
        const { error } = await linkDb.auth.signInWithPassword({ email: CLIENT_EMAIL, password: key });
        if (error) { setBadLink(true); await linkDb.auth.signOut({ scope: "local" }); }
      }
      const l = linkDb.auth.onAuthStateChange((_e, s) => setLink(s));
      unsubscribe = () => l.data.subscription.unsubscribe();
    })();
    return () => { a.data.subscription.unsubscribe(); unsubscribe(); };
  }, []);

  if (!adminDb) return <Message><p>Content Hub isn't connected to its database yet. Add the Supabase values in Vercel, then redeploy.</p></Message>;
  if (admin === undefined || link === undefined) return <Message><p className="text-muted">Loading…</p></Message>;

  const session = admin ?? link;
  setConnection(admin ? adminDb : linkDb);
  if (session) return <Hub key={session.user.id} editing={!!admin} />;

  return (
    <Message>
      <Logo size={120} />
      <h1 className="text-xl font-semibold">Content Hub</h1>
      <p className="text-muted">{badLink
        ? "This link no longer works. Please ask for a new one."
        : "Open the private link you were sent to see the calendar."}</p>
      <details className="w-full rounded-2xl border border-line bg-card p-4 text-left">
        <summary className="cursor-pointer text-sm font-medium">I manage this calendar</summary>
        <div className="mt-3"><PasswordForm /></div>
      </details>
    </Message>
  );
}

function Hub({ editing }: { editing: boolean }) {
  const [role, setRole] = useState<string | null | undefined>(undefined);
  const [posts, setPosts] = useState<Post[]>([]);
  const [reels, setReels] = useState<Reel[]>([]);
  const [error, setError] = useState("");
  const [view, setView] = useState<"calendar" | "board" | "list">("calendar");
  const [month, setMonth] = useState(() => new Date(new Date().getFullYear(), new Date().getMonth(), 1));
  const [openPost, setOpenPost] = useState<string | null>(null);
  const [openReel, setOpenReel] = useState<string | null>(null);
  const [adding, setAdding] = useState<string | null>(null);
  const canEdit = role === "admin";
  const [askPassword, setAskPassword] = useState(false);
  const [live, setLive] = useState(false);
  const [showActivity, setShowActivity] = useState(false);
  const [importing, setImporting] = useState(false);
  const [showMore, setShowMore] = useState(false);
  const [boardStatus, setBoardStatus] = useState<string>(STATUSES[0]);

  // The chosen view stays in the address (?view=board), so the phone bar and a refresh both land in the right place.
  useEffect(() => {
    const v = new URLSearchParams(window.location.search).get("view");
    if (v === "calendar" || v === "board" || v === "list") setView(v);
  }, []);
  const pickView = (v: "calendar" | "board" | "list") => {
    setView(v);
    const url = new URL(window.location.href);
    url.searchParams.set("view", v);
    window.history.replaceState(null, "", url);
  };

  const latestLoad = useRef(0);

  const load = useCallback(async () => {
    const mine = ++latestLoad.current;
    const db = supabase!;
    const [r, p, v] = await Promise.all([
      db.rpc("my_role"),
      db.from("posts").select("*, captions(platform, body), materials(id, label, url, file_path, position), comments(id, body, created_at, author:people(name))"),
      db.from("reels").select("*, reel_captions(platform, body), reel_comments(id, body, created_at, author:people(name))"),
    ]);
    if (mine !== latestLoad.current) return; // a newer load is on its way
    if (r.error || p.error || v.error) return setError("We couldn't load your content. Check your connection and refresh.");
    setError("");
    setRole(r.data);
    setPosts(p.data as Post[]);
    setReels(v.data as Reel[]);
  }, []);

  // Live updates: when anyone changes something, reload within a moment.
  useEffect(() => {
    const db = supabase!;
    let timer: ReturnType<typeof setTimeout>;
    let closed = false;
    const soon = () => { clearTimeout(timer); timer = setTimeout(load, 400); };
    const channel = db.channel("content-hub");
    for (const table of ["posts", "captions", "materials", "comments", "reels", "reel_captions", "reel_comments"]) {
      channel.on("postgres_changes", { event: "*", schema: "public", table }, soon);
    }
    db.realtime.setAuth().then(() => {
      if (closed) return;
      channel.subscribe((status) => { setLive(status === "SUBSCRIBED"); if (status === "SUBSCRIBED") soon(); });
    });

    // Phones pause pages in the background, so also catch up on return.
    const wake = () => document.visibilityState === "visible" && load();
    load();
    window.addEventListener("focus", load);
    document.addEventListener("visibilitychange", wake);
    return () => {
      closed = true;
      clearTimeout(timer);
      db.removeChannel(channel);
      window.removeEventListener("focus", load);
      document.removeEventListener("visibilitychange", wake);
    };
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

  async function setStatus(kind: "post" | "reel", id: string, status: string) {
    if (kind === "post") setPosts((all) => all.map((p) => (p.id === id ? { ...p, status } : p)));
    else setReels((all) => all.map((r) => (r.id === id ? { ...r, status } : r)));
    const { data, error } = await supabase!.from(kind === "post" ? "posts" : "reels").update({ status }).eq("id", id).select("id");
    if (error || !data?.length) { await load(); setError("That change couldn't be saved, so it was put back."); }
  }

  const stopEditing = () => adminDb!.auth.signOut({ scope: "local" });

  if (role === undefined) return <Message><p className="text-muted">{error || "Loading your content…"}</p></Message>;
  if (role === null) return (
    <Message><p>You're signed in, but this account hasn't been given access yet. Run the "add me" step in the setup guide.</p>
      <button className="btn" onClick={() => supabase!.auth.signOut({ scope: "local" })}>Sign out</button></Message>
  );

  const post = posts.find((p) => p.id === openPost);
  const reel = reels.find((r) => r.id === openReel);
  const shift = (n: number) => setMonth(new Date(month.getFullYear(), month.getMonth() + n, 1));
  const today = toKey(new Date());

  return (
    <div className="mx-auto max-w-7xl p-3 pb-28 sm:p-6 sm:pb-6">
      <AppHeader page="content" title="Content Hub" live={live} editing={editing} onEditing={() => (editing ? stopEditing() : setAskPassword(true))} />

      {/* Tools row. On phones these move to the bottom bar (views) and the + Add button. */}
      <div className="mt-4 hidden flex-wrap items-center gap-2 sm:flex">
        <nav className="flex rounded-xl border border-line bg-card p-1" aria-label="Views">
          {(["calendar", "board", "list"] as const).map((v) => (
            <button key={v} onClick={() => pickView(v)} aria-pressed={view === v}
              className={`rounded-lg px-4 py-1.5 text-sm font-medium capitalize ${view === v ? "bg-[var(--primary)] text-white" : "text-muted hover:text-ink"}`}>{v}</button>
          ))}
        </nav>
        <span className="mr-auto" />
        {canEdit && <button className="btn" onClick={() => setShowActivity(true)}>Activity</button>}
        <DataMenu posts={posts} reels={reels} canEdit={canEdit} onImport={() => setImporting(true)} />
        {canEdit && <button className="btn btn-primary" onClick={() => setAdding(today)}>+ Add</button>}
      </div>

      {error && <p role="alert" className="mt-4 rounded-xl pill-bad p-3 text-sm">{error}</p>}

      <main className="mt-6">
        <StatusStrip posts={posts} reels={reels} {...(view === "board" ? { active: boardStatus, onPick: setBoardStatus } : {})} />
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
            <Legend />
          </>
        ) : view === "board" ? (
          <Board posts={posts} reels={reels} canEdit={canEdit} active={boardStatus} onStatus={setStatus}
            onOpenPost={(p) => setOpenPost(p.id)} onOpenReel={(r) => setOpenReel(r.id)} />
        ) : (
          <ListView posts={posts} reels={reels} onOpenPost={(p) => setOpenPost(p.id)} onOpenReel={(r) => setOpenReel(r.id)} />
        )}
      </main>

      {post && <PostEditor key={post.id} post={post} canEdit={canEdit} onClose={() => setOpenPost(null)} onChanged={load} />}
      {reel && <ReelEditor key={reel.id} reel={reel} canEdit={canEdit} onClose={() => setOpenReel(null)} onChanged={load} />}
      {showActivity && canEdit && <ActivityFeed onClose={() => setShowActivity(false)} onOpenPost={setOpenPost} onOpenReel={setOpenReel} />}
      {importing && <ImportPanel posts={posts} onClose={() => setImporting(false)} onDone={load} />}
      {askPassword && <SidePanel title="Editing" onClose={() => setAskPassword(false)}><PasswordForm /></SidePanel>}
      {canEdit && <button className="btn btn-primary fixed bottom-20 right-4 z-20 !rounded-full !px-5 !py-3 shadow-lg sm:hidden" style={{ marginBottom: "env(safe-area-inset-bottom)" }} onClick={() => setAdding(today)}>+ Add</button>}
      <BottomNav page="content" view={view} onView={pickView} onMore={() => setShowMore(true)} />
      {showMore && (
        <SidePanel title="More" onClose={() => setShowMore(false)}>
          {canEdit && <button className="btn block w-full !py-3 text-left" onClick={() => { setShowMore(false); setShowActivity(true); }}>Activity (latest changes)</button>}
          <DataMenu list posts={posts} reels={reels} canEdit={canEdit} onImport={() => setImporting(true)} onDone={() => setShowMore(false)} />
        </SidePanel>
      )}
      {adding && <AddPanel date={adding} onClose={() => setAdding(null)} onSaved={load} />}
    </div>
  );
}
