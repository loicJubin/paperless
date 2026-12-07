# paperless-ngx on rootless Podman (Quadlet)

```
quadlet/   Quadlet units, symlinked to ~/.config/containers/systemd/paperless
env/       *.env.example templates (real env files live in ~/.config/paperless, not in git)
install.sh creates the symlink + env files, then reloads systemd
```

## First install
    ./install.sh
    $EDITOR ~/.config/paperless/paperless.env
    loginctl enable-linger "$USER"
    systemctl --user start paperless-pod.service

## Update after changing the units
    git pull
    systemctl --user daemon-reload
    systemctl --user restart paperless-pod.service
