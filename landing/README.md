# Kazakh promotional landing page

This standalone React/Vite entry publishes to GitHub Pages at
https://eldar0904.github.io/english-city/.

Run `npm ci` and `npm run build:landing` from the repository root.
The GitHub Actions workflow publishes `dist-landing` after changes to the
landing page are pushed to `main`.

The existing application and its Vercel build remain separate. Course,
free-lesson, and pricing links open https://english-city-topaz.vercel.app.
The landing page includes a local interactive sample exercise. It does not
connect to Supabase or expose a demo administration interface. Subscription
prices are shown on the application's pricing page rather than duplicated here.
