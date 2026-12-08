// Recorded audio: natural-voice MP3s made by scripts/build-audio.ts for every word and phrase in the
// courses, so listening works on devices without an English browser voice.
import clips from "../data/audioClips.json";
import { clipKey } from "./clipKey";

const available = new Set<string>(clips as string[]);

/** The recorded clip for a text, or null when there is none (the browser voice is used instead). */
export function clipUrl(text: string) {
  const key = clipKey(text);
  return available.has(key) ? `/audio/clips/${key}.mp3` : null;
}

let current: HTMLAudioElement | null = null;

export function stopClip() {
  if (current) {
    current.pause();
    current = null;
  }
}

/** Plays a clip; resolves true when it finished, false when it could not play. */
export function playClip(url: string, playbackRate = 1): Promise<boolean> {
  stopClip();
  return new Promise((resolve) => {
    const audio = new Audio(url);
    current = audio;
    audio.playbackRate = playbackRate;
    let settled = false;
    const done = (ok: boolean) => {
      if (settled) return;
      settled = true;
      if (current === audio) current = null;
      resolve(ok);
    };
    audio.onended = () => done(true);
    audio.onpause = () => done(true);
    audio.onerror = () => done(false);
    audio.play().catch(() => done(false));
  });
}
