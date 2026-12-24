# .systems

One folder per machine in `hosts/`: `pro` (MacBook Pro) and `mini` (Mac mini).
Everything in `modules/` and `.config/` is shared. To add a machine, see the comment
in `flake.nix`.

Replace `<host>` below with the machine's name.

## Set up a fresh Mac

Create the user as `josh`, then:

1. Install Apple's command line developer tools, which include `git`. Wait for the
   installer window to finish before moving on.

   ```sh
   xcode-select --install
   ```

2. Install Homebrew. nix-darwin manages packages but not Homebrew itself. Run the
   "Next steps" it prints so `brew` and `zed` are on PATH.

   ```sh
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

3. Install Nix, using the installer nix-darwin recommends. Open a new terminal afterwards.

   ```sh
   curl -sSf -L https://install.lix.systems/lix | sh -s -- install
   ```

4. Set up SSH for GitHub:
   - [Generate an SSH key and add it to the ssh-agent](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)
   - [Add the SSH key to your GitHub account](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account)

5. Clone this repo.

   ```sh
   git clone git@github.com:JoshuaSchell/.systems.git ~/.systems
   cd ~/.systems
   ```

6. Run the first build.

   ```sh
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
