import type { AnchorHTMLAttributes } from 'react';

export const PLATFORM_URL = 'https://english-city-topaz.vercel.app';
export const asset = (path: string) => `${import.meta.env.BASE_URL}${path}`;

export function Link({ to, ...props }: AnchorHTMLAttributes<HTMLAnchorElement> & { to: string }) {
  const href = to === '/' ? import.meta.env.BASE_URL
    : to === '/platform' ? `${PLATFORM_URL}/`
    : to.startsWith('/') ? `${PLATFORM_URL}${to}` : to;
  return <a {...props} href={href} />;
}
