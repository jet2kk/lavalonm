# Lavalink v4 on Render

This repository deploys a standalone Lavalink v4 node. It does not include or modify your Discord bot.

## Included sources

- YouTube: official Lavalink YouTube plugin.
- SoundCloud: Lavalink built-in SoundCloud source.
- Spotify: LavaSrc resolves Spotify track/album/playlist metadata and mirrors tracks to playable YouTube/SoundCloud results. Spotify itself is not streamed directly.

## Deploy with Render Blueprint

1. Create a GitHub repository and upload all files in this folder to its root.
2. In Render, choose **New +** -> **Blueprint**.
3. Connect the GitHub repository containing `render.yaml`.
4. Render reads `render.yaml`; confirm the service and deploy.
5. In the Render service dashboard, open **Environment** and add:
   - `SPOTIFY_CLIENT_ID`: your Spotify Developer app client ID.
   - `SPOTIFY_CLIENT_SECRET`: your Spotify Developer app client secret.
6. Save changes and trigger **Manual Deploy** -> **Deploy latest commit** if Render does not redeploy automatically.
7. Wait for the deploy logs to show Lavalink started successfully.

## Spotify API credentials

Create an app at https://developer.spotify.com/dashboard/ and copy its Client ID and Client Secret into Render Environment. Do not put these credentials in GitHub or share them publicly.

## Connect your existing Discord bot

In your bot's Lavalink node settings, use:

- Host: `YOUR-SERVICE-NAME.onrender.com` (hostname only; no `https://`)
- Port: `443`
- Secure / SSL: `true`
- Password: the value of `LAVALINK_SERVER_PASSWORD` in Render Environment
- WebSocket URL, if your library asks for one: `wss://YOUR-SERVICE-NAME.onrender.com`

Render terminates TLS at its edge, so clients connect over HTTPS/WSS on port 443. Do not use port 10000 from your Discord bot.

## Test the node

Open `https://YOUR-SERVICE-NAME.onrender.com/version` in a browser. Lavalink's REST endpoint may require an `Authorization` header depending on the route/client; a 401 response means the service is reachable but the request is unauthenticated. A healthy deploy should also show the Lavalink startup message in Render Logs.

## Important: Render Free

Render Free web services sleep after 15 minutes without inbound traffic and can take around a minute to wake. A music bot needs a persistent WebSocket, so Free is for testing only and is not suitable for reliable 24/7 music. Use a paid always-on Render web service for production.

## Security

- Keep `LAVALINK_SERVER_PASSWORD` secret and use a long random value.
- Never commit Spotify credentials or your Lavalink password to GitHub.
- Anyone with the node host and password can use your Lavalink node; rotate the password if it leaks.
