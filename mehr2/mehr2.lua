MEHR2 = {
    -- a provider is a package manager
    providers = {
        {
            -- list all packages to be installed with the pacman provider,
            name = "pacman",
            packages = {
                "git",
                "fish",
                "imagemagick",
                "firefox",
                "flameshot",
                "pipewire",
                "dunst",
                "rofi",
                "playerctl",
                "brightnessctl",
                "network-manager-applet",
                "thunar",
                "xorg-xwayland",

                "sway",
                "swaybg",
                "swayidle",
                "swaylock",
                "xdg-desktop-portal",
                "xdg-desktop-portal-wlr",
                "fuzzel",
                "wl-clipboard",

                -- Avoid package groups here.
                -- mehr2 queries package names (eg. via pacman -Q), not group aliases.
                -- Groups like "i3" may appear missing in `mehr info` even when their
                -- member packages are installed, so list individual packages explicitly.

                -- i3
                "i3-wm",
                "i3lock",
                "i3blocks",
                "i3status",

                "acpi",
                "zathura",
                "curl",
                "base-devel",
                "pamixer",
                "hugo",
                "go",
                "ghostty",
                "rustup",
                "yazi",
                "github-cli",

                "tree-sitter",
                "tree-sitter-cli",
                "neovim",
            },
        },
        -- list all packages to be installed with the cargo provider
        { name = "cargo", packages = { "bat", "ripgrep", "eza" } },
        -- packages installed via brew, mainly for macOS. On machines without brew
        -- this provider is skipped automatically; on Arch the equivalents are
        -- installed by the pacman provider above (hence the duplicates).
        -- bat/ripgrep are intentionally omitted here since cargo already owns them
        -- and cargo runs on macOS too.
        {
            name = "brew",
            packages = {
                -- fish is installed from the official prebuilt macOS .pkg instead of
                -- brew: in a custom (non /usr/local) prefix brew has to build fish's
                -- rust/llvm/python deps from source, which takes hours.
                "git",
                "gh",          -- github-cli on pacman
                "go",
                "rustup",
                "hugo",
                "tree-sitter", -- brew's formula bundles the CLI (tree-sitter-cli)
                "curl",
                "imagemagick",
                "yazi",
                "ghostty",     -- cask; `brew install ghostty` resolves it
                "neovim",
            },
        },
        -- scratch runs these IF the scratch.identifier is not in the lock file
        {
            name = "scratch",
            packages = {
                {
                    -- the name of the package we are installing from scratch
                    identifier = "rustup-tooling",
                    -- this will error if rustup is not in the path or not executable
                    needs = { "rustup" },
                    -- the script to run in $SHELL in a /tmp directory
                    -- If the exit code is non-zero, the install is considered a failure.
                    script = [[
                        # chose default toolchain, depending on arch-os combination
                        rustup default stable

                        rustup component add rust-docs
                        rustup component add cargo
                        rustup component add clippy
                        rustup component add rustfmt
                        rustup component add rust-analyzer
                    ]]
                },
                {
                    identifier = "sway-session",
                    needs = { "sway" },
                    script = [[
                        chmod +x ~/.config/sway/start
                    ]]
                },
                {
                    -- configure the global git identity and credential storage
                    identifier = "git-credentials",
                    needs = { "git" },
                    script = [[
                        git config --global user.name "xnacly"
                        git config --global user.email "47723417+xnacly@users.noreply.github.com"
                        git config --global credential.helper store
                    ]]
                }
            },
        }
    },
}
