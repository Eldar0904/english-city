import { isSupabaseConfigured } from "./supabase";

/**
 * Class mode: for teaching current students before accounts and payments go live.
 * No sign-in, prices or admin; every published lesson is open; progress stays in the
 * student's browser; writing and recordings go to the teacher's Telegram through
 * /api/telegram. On whenever Supabase isn't configured. Set VITE_DEMO_MODE=true to get
 * the old demo (sign in as student or admin, browser-only data) back for development.
 */
export const CLASS_MODE = !isSupabaseConfigured && import.meta.env.VITE_DEMO_MODE !== "true";

/** Pages that don't exist in class mode. */
export const CLASS_MODE_HIDDEN = ["/pricing", "/checkout", "/account", "/login", "/signup", "/start", "/admin"];

export const hiddenInClassMode = (path: string) =>
  CLASS_MODE && CLASS_MODE_HIDDEN.some((hidden) => path === hidden || path.startsWith(`${hidden}/`));
