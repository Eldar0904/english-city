// The file name of a recorded clip. Shared by the site and scripts/build-audio.ts, so both agree.

function fnv(text: string, seed: number) {
  let hash = seed >>> 0;
  for (let i = 0; i < text.length; i++) {
    hash ^= text.charCodeAt(i);
    hash = Math.imul(hash, 0x01000193) >>> 0;
  }
  return hash.toString(16).padStart(8, "0");
}

/** A stable file name for a text: the same text always maps to the same clip. */
export function clipKey(text: string) {
  const normal = text.trim().replace(/\s+/g, " ");
  return fnv(normal, 0x811c9dc5) + fnv(normal, 0x01234567);
}
