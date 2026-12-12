// Official brand marks for the platforms, drawn at one size so they line up.
// Icon artwork: Font Awesome Free (https://fontawesome.com), licensed CC BY 4.0.
// Facebook, Instagram, LinkedIn, YouTube and Substack are trademarks of their owners;
// the marks are used here only to label each platform.
const ICON: Record<string, { w: number; h: number; d: string }> = {
  facebook: { w: 512, h: 512, d: "M512 256C512 114.6 397.4 0 256 0S0 114.6 0 256C0 376 82.7 476.8 194.2 504.5l0-170.3-52.8 0 0-78.2 52.8 0 0-33.7c0-87.1 39.4-127.5 125-127.5 16.2 0 44.2 3.2 55.7 6.4l0 70.8c-6-.6-16.5-1-29.6-1-42 0-58.2 15.9-58.2 57.2l0 27.8 83.6 0-14.4 78.2-69.3 0 0 175.9C413.8 494.8 512 386.9 512 256z" },
  instagram: { w: 448, h: 512, d: "M224.3 141a115 115 0 1 0 -.6 230 115 115 0 1 0 .6-230zm-.6 40.4a74.6 74.6 0 1 1 .6 149.2 74.6 74.6 0 1 1 -.6-149.2zm93.4-45.1a26.8 26.8 0 1 1 53.6 0 26.8 26.8 0 1 1 -53.6 0zm129.7 27.2c-1.7-35.9-9.9-67.7-36.2-93.9-26.2-26.2-58-34.4-93.9-36.2-37-2.1-147.9-2.1-184.9 0-35.8 1.7-67.6 9.9-93.9 36.1s-34.4 58-36.2 93.9c-2.1 37-2.1 147.9 0 184.9 1.7 35.9 9.9 67.7 36.2 93.9s58 34.4 93.9 36.2c37 2.1 147.9 2.1 184.9 0 35.9-1.7 67.7-9.9 93.9-36.2 26.2-26.2 34.4-58 36.2-93.9 2.1-37 2.1-147.8 0-184.8zM399 388c-7.8 19.6-22.9 34.7-42.6 42.6-29.5 11.7-99.5 9-132.1 9s-102.7 2.6-132.1-9c-19.6-7.8-34.7-22.9-42.6-42.6-11.7-29.5-9-99.5-9-132.1s-2.6-102.7 9-132.1c7.8-19.6 22.9-34.7 42.6-42.6 29.5-11.7 99.5-9 132.1-9s102.7-2.6 132.1 9c19.6 7.8 34.7 22.9 42.6 42.6 11.7 29.5 9 99.5 9 132.1s2.7 102.7-9 132.1z" },
  linkedin: { w: 448, h: 512, d: "M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z" },
  youtube: { w: 576, h: 512, d: "M549.7 124.1C543.5 100.4 524.9 81.8 501.4 75.5 458.9 64 288.1 64 288.1 64S117.3 64 74.7 75.5C51.2 81.8 32.7 100.4 26.4 124.1 15 167 15 256.4 15 256.4s0 89.4 11.4 132.3c6.3 23.6 24.8 41.5 48.3 47.8 42.6 11.5 213.4 11.5 213.4 11.5s170.8 0 213.4-11.5c23.5-6.3 42-24.2 48.3-47.8 11.4-42.9 11.4-132.3 11.4-132.3s0-89.4-11.4-132.3zM232.2 337.6l0-162.4 142.7 81.2-142.7 81.2z" },
  substack: { w: 448, h: 512, d: "M448 512L224 386.4 0 512 0 230.7 448 230.7 448 512zm0-336.2l-448 0 0-60.5 448 0 0 60.5zM448 0L448 60.5 0 60.5 0 0 448 0z" },
};
// Official brand colours. On the dark background, Facebook and LinkedIn use a lighter shade of their blue so they stay clear.
const COLOR: Record<string, string> = {
  Facebook: "text-[#1877F2] dark:text-[#4c9aff]", Instagram: "", LinkedIn: "text-[#0A66C2] dark:text-[#3d9be9]", Substack: "text-[#FF6719]", YouTube: "text-[#FF0000] dark:text-[#ff4e45]",
};

export default function PlatformIcon({ platform, size = 22 }: { platform: string; size?: number }) {
  const i = ICON[platform.toLowerCase()];
  if (!i) return null;
  // Every icon sits in the same square box and is centred in it.
  return (
    <svg viewBox={`0 0 ${i.w} ${i.h}`} width={size} height={size} role="img" aria-label={platform}
      preserveAspectRatio="xMidYMid meet" className={`shrink-0 ${COLOR[platform]}`}>
      {platform === "Instagram" && (
        <defs>
          <linearGradient id="kof-instagram" x1="0" y1="1" x2="1" y2="0">
            <stop offset="0" stopColor="#FEDA75" /><stop offset=".3" stopColor="#FA7E1E" />
            <stop offset=".6" stopColor="#D62976" /><stop offset=".85" stopColor="#962FBF" />
            <stop offset="1" stopColor="#4F5BD5" />
          </linearGradient>
        </defs>
      )}
      <path d={i.d} fill={platform === "Instagram" ? "url(#kof-instagram)" : "currentColor"} className={COLOR[platform]} />
    </svg>
  );
}
