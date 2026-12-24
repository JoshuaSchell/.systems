# .systems

One folder per machine in `hosts/`: `pro` (MacBook Pro) and `mini` (Mac mini).
Everything in `modules/` and `.config/` is shared. To add a machine, see the comment
in `flake.nix`.

Replace `<host>` below with the machine's name.

## Set up a fresh Mac

Create the user as `josh`, then:

```sh
# 1. Homebrew (also installs git). nix-darwin manages packages but not Homebrew itself.
#    Run the "Next steps" it prints so `brew` and `zed` are on PATH.
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 2. Nix, using the installer nix-darwin recommends. Open a new terminal afterwards.
curl -sSf -L https://install.lix.systems/lix | sh -s -- install

# 3. This repo (HTTPS, since there is no SSH key yet).
git clone https://github.com/JoshuaSchell/.systems.git ~/.systems
cd ~/.systems

# 4. First build.
sudo nix run nix-darwin/master#darwin-rebuild -- switch --flake ".#<host>"
```

By hand:

- Allow skhd in System Settings > Privacy & Security > Accessibility.
- Sign in to Tailscale: `sudo tailscale up`.

## Apply changes

```sh
sudo darwin-rebuild switch --flake ~/.systems"#<host>"
```

This uninstalls any Homebrew package not listed in `modules/darwin/homebrew.nix`,
including its app data (`cleanup = "zap"`).
