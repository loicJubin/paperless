# paperless-ngx on rootless Podman (Quadlet)

Clone this repo to `~/services/paperless` (the units mount its folders from there).

```
quadlet/    Quadlet units, symlinked to ~/.config/containers/systemd/paperless
env/        *.env.example templates (real env files live in ~/.config/paperless, not in git)
data/       SQLite database + search index   ┐
media/      stored documents                 │ contents git-ignored,
consume/    drop files here to import them   │ folders kept with .gitkeep
export/     document_exporter output         ┘
install.sh  creates the symlink + env file, then reloads systemd
```

## First install
    mkdir -p ~/services
    git clone https://github.com/loicJubin/paperless ~/services/paperless
    cd ~/services/paperless && ./install.sh
    $EDITOR ~/.config/paperless/paperless.env
    loginctl enable-linger "$USER"
    systemctl --user start paperless-pod.service

## AI (local Ollama)
`paperless-ollama` runs next to the pod (own container, NVIDIA GPU, shared `paperless` network). Pull the model once after the first start:

    podman exec paperless-ollama ollama pull llama3.1

Then enable the suggestions in `~/.config/paperless/paperless.env` (see `PAPERLESS_AI_*`
in `env/paperless.env.example`) and restart the pod. Document content stays on this server.

## Update after changing the units
    git pull
    systemctl --user daemon-reload
    systemctl --user restart paperless-pod.service

## Warning
`data/` and `media/` hold your documents. Never run `git clean -x` in this repo,
and back up with `document_exporter` (see paperless docs), not by copying a running database.
