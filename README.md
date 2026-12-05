# Meridian static mirror

This repository publishes the static Meridian game shelf to GitHub Pages.

The workflow downloads the already-built static mirror from
`https://meridian-static.vercel.app` and deploys it as a GitHub Pages site.
Sign-in and play hand off to the canonical Freebuff origin.

The shelf is five origins across four providers: Freebuff Sites and Cloudflare
Pages (both Cloudflare), Vercel, GitHub Pages, and the host PC via Tailscale
Funnel. `netlify.toml` and `render.yaml` are here so Netlify or Render can build
the same `_site` once an account is connected.
