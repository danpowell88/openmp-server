# openmp-server

[open.mp](https://open.mp/) (GTA: San Andreas multiplayer, compatible with SA-MP 0.3.7 clients) server
image, built on GitHub Actions from the official Linux release (v1.6.7).

Image: `ghcr.io/danpowell88/openmp-server:latest` (rebuilt on push and weekly for Debian updates).

```sh
docker run -d --name openmp -p 7777:7777/udp -v /path/to/omp:/data ghcr.io/danpowell88/openmp-server:latest
```

On first start the release tree (example `config.json`, gamemodes, filterscripts, components) is copied
into `/data`; after that only `omp-server` and `components/` are refreshed from the image, so your
`config.json`, gamemodes and scriptfiles are kept. Runs as a non-root user and works with
`--read-only --cap-drop=ALL` (`/data` must be writable by the UID you run as).

Edit `/data/config.json` (name, port, `announce`, `main_scripts`, `rcon.password`, ...). See
<https://open.mp/docs/server/config.json>.
