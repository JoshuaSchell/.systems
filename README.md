# .systems

systems and machine replication

## Set up a fresh Mac

Create the user as `josh`

1. Install Apple's command line developer tools, which include `git`. Wait for the
   installer window to finish.

   ```sh
   xcode-select --install
   ```

2. Set up SSH for GitHub:
   - [Generate an SSH key and add it to the ssh-agent](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)
   - [Add the SSH key to your GitHub account](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account)

3. Clone this repo. The first time, SSH asks whether to trust github.com: check the
   fingerprint against [GitHub's list](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints)
   and type `yes` in full.

   ```sh
   git clone git@github.com:JoshuaSchell/.systems.git ~/.systems
   ```

4. Run the install script with this machine's name from `hosts/` (`pro` or `mini`). It
   installs Homebrew and Nix, then does the first build. It asks for your password, and
   it can be run again if a step fails.

   ```sh
   ~/.systems/install.sh mini
   ```

   Or run the same steps yourself:

   ```sh
   # Homebrew
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> ~/.zprofile

   # Nix (Lix). Open a new terminal afterwards.
   curl -fsSL https://install.lix.systems/lix | sh -s -- install

   # First build
   sudo nix run nix-darwin/master#darwin-rebuild -- switch --flake ~/.systems"#mini"
   ```

By hand:

- Sign in to Tailscale: `sudo tailscale up`. The install script runs this for you.
- Turn on skhd and Hex in System Settings > Privacy & Security > Accessibility. The
  install script opens this page when it finishes.
- In T3 Code, add the Nord theme (the Open VSX one by arcticicestudio) and use it for
  dark mode. Its other settings come from this repo.

## Apply changes

```sh
sudo darwin-rebuild switch --flake ~/.systems"#<host>"
```

This uninstalls any Homebrew package not listed in `modules/darwin/homebrew.nix`,
including its app data (`cleanup = "zap"`).
