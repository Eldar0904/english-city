import { relayToTelegram } from "../src/lib/telegramRelay.js";

declare const process: { env: Record<string, string | undefined> };

/** Vercel function: forwards a student's writing or recordings to the teacher's Telegram.
 * Set TELEGRAM_BOT_TOKEN and TELEGRAM_CHAT_ID in the Vercel project's environment variables. */
export async function POST(request: Request) {
  return relayToTelegram(request, { token: process.env.TELEGRAM_BOT_TOKEN, chatId: process.env.TELEGRAM_CHAT_ID });
}
