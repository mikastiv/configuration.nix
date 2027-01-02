{
  pkgs,
  config,
  pkgs-unstable,
  username,
  host,
  inputs,
  ...
}:

{
  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.backupFileExtension = "backup";
  home.overwriteBackup = true;

  home.file = {
    ".config/hypr/hyprland.lua".source = dotfiles/hyprland/hyprland.lua;
    ".config/ncdu/config".source = dotfiles/ncdu/config;
    ".config/lazygit/config.yml".source = dotfiles/lazygit/config.yml;
    ".config/mitos/config.toml".source = dotfiles/mitos/config.toml;
    ".config/mitos/languages.toml".source = dotfiles/mitos/languages.toml;
    ".config/mitos/runtime" = {
      source = dotfiles/mitos/runtime;
      recursive = true;
    };
    ".config/yazi/yazi.toml".source = dotfiles/yazi/yazi.toml;
    ".config/ghostty/config".source = dotfiles/ghostty/config;
    ".config/starship.toml".source = dotfiles/starship/starship.toml;
    ".ssh/config".source = dotfiles/ssh/config;
    ".zig-completions" = {
      source = inputs.zig-completions;
      recursive = true;
    };
    ".config/mozilla/firefox/default/chrome" = {
      source = pkgs.fetchzip {
        url = "https://github.com/edelvarden/material-fox-updated/releases/download/v2.0.0/chrome.zip";
        hash = "sha256-zTFiDSSnHoEM5X0vJjaguue5e2SqbXKcmclMoar+C5Q=";
        postFetch = ''
          rm "$out/theme-material-blue.css";
        '';
      };
      recursive = true;
    };
    ".config/mozilla/firefox/default/chrome/theme-material-blue.css".source =
      config.lib.file.mkOutOfStoreSymlink "${config.xdg.configHome}/dms/firefox.css";
    ".config/mozilla/firefox/default/chrome/custom.css".text = ''
      /* Tab text */
      .tabbrowser-tab .tab-label {
        font-size: 15px !important;
      }

      /* Tab height */
      :root, body {
        --tab-min-height: 40px !important;
      }

      /* Address bar text */
      #urlbar-input, #searchbar {
        font-size: 16px !important;
      }

      /* Bookmarks bar separators */
      #PlacesToolbarItems toolbarseparator {
        appearance: none !important;
        border: none !important;
        padding: 0 !important;
        box-shadow: none !important;
        width: 1px !important;
        min-width: 1px !important;
        max-width: 1px !important;
        height: 20px !important;
        margin: auto 8px !important;
        background: var(--md-text-secondary) !important;
        opacity: 0.6 !important;
      }

      /* Active tab */
      .tabbrowser-tab[selected] .tab-background {
        background: color-mix(
          in srgb,
          var(--md-text-secondary) 15%,
          var(--md-background-color-100)
        ) !important;
      }

      .tabbrowser-tab[selected] .tab-label {
        color: var(--md-text-secondary) !important;
        font-weight: 600 !important;
      }
    '';
  };

  home.sessionVariables = {
    EDITOR = "ms";
    NIXOS_OZONE_WL = "1";
  };

  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    setSessionVariables = true;
    templates = null;
    publicShare = null;
    projects = null;
  };

  home.packages = with pkgs; [
    pkgs-unstable.godot
    pkgs-unstable.kicad
    pkgs-unstable.osu-lazer-bin
    pkgs-unstable.renderdoc
    pkgs-unstable.rgp
    amdgpu_top
    dix
    dolphin-emu
    dux-gop
    file
    ghidra
    inferno
    krita
    lm_sensors
    man-pages
    man-pages-posix
    mupen64plus
    nixd
    nixfmt
    ncdu
    perf
    poppler
    poop
    psmisc
    tinyxxd
    tokei
    transcribe
    usbutils
    vlc
    wl-clipboard
    _7zz

    inputs.mitos.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.raddebugger.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.ziginit.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  programs = {
    bat.enable = true;
    fastfetch.enable = true;
    jq.enable = true;
    lazygit.enable = true;
    ripgrep.enable = true;

    btop = {
      enable = true;
      settings = {
        color_theme = "TTY";
        theme_background = false;
        tty_mode = false;
      };
    };

    fd = {
      enable = true;
      hidden = true;
    };

    codex = {
      enable = true;
      package = pkgs-unstable.codex;
    };

    starship = {
      enable = true;
      enableZshIntegration = true;
    };

    direnv = {
      enable = true;
      enableZshIntegration = true;
      enableGitIntegration = true;
      nix-direnv.enable = true;
    };

    vesktop = {
      enable = true;
      package = pkgs-unstable.vesktop;
    };

    nh = {
      enable = true;
      clean.enable = true;
      clean.extraArgs = "--keep 10 --keep-since 5d";
      flake = "/home/${username}/.flake";
    };

    eza = {
      enable = true;
      git = true;
      colors = "auto";
      icons = "auto";
      enableZshIntegration = true;
    };

    ghostty = {
      enable = true;
      enableZshIntegration = true;
    };

    yazi = {
      enable = true;
      enableZshIntegration = true;
      shellWrapperName = "yy";
    };

    thunderbird = {
      enable = true;
      profiles.${username} = {
        isDefault = true;
      };
      settings = {
        "general.useragent.override" = "";
        "privacy.donottrackheader.enabled" = true;
      };
    };

    zsh = {
      enable = true;
      autosuggestion.enable = true;
      defaultKeymap = "emacs";
      shellAliases = {
        cat = "bat";
        nix-rebuild = "sudo nixos-rebuild switch --flake /home/${username}/.flake#${host}";
      };
      completionInit = ''
        fpath=(/home/${username}/.zig-completions $fpath)
        autoload -U compinit
        compinit
      '';
      history = {
        append = true;
        share = true;
        findNoDups = true;
        ignoreAllDups = true;
        ignoreDups = true;
        ignoreSpace = true;
      };
    };

    fzf = {
      enable = true;
      enableZshIntegration = true;
    };

    diff-so-fancy = {
      enable = true;
      enableGitIntegration = true;
    };

    firefox = {
      enable = true;
      configPath = "${config.xdg.configHome}/mozilla/firefox";

      policies = {
        PasswordManagerEnabled = false;
        OfferToSaveLogins = false;
      };

      profiles.default = {
        isDefault = true;

        settings = {
          "browser.startup.page" = 3; # Restore tabs on startup
          "browser.toolbars.bookmarks.visibility" = "always";

          "signon.rememberSignons" = false;
          "signon.autofillForms" = false;
          "signon.generation.enabled" = false;
          "signon.management.page.enabled" = false;

          "widget.use-xdg-desktop-portal.file-picker" = 1;

          # material fox
          "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
          "svg.context-properties.content.enabled" = true;
          "userChrome.theme-material" = true;
        };

        search = {
          default = "ddg";
          force = true;

          engines = {
            bing.metaData.hidden = true;
          };
        };

        extensions = {
          packages = with pkgs.nur.repos.rycee.firefox-addons; [
            ublock-origin
            onepassword-password-manager
            darkreader
            decentraleyes
            privacy-badger
          ];
        };
      };
    };

    git = {
      enable = true;
      lfs.enable = true;
      ignores = [ "*.swp" ];
      signing = {
        format = "ssh";
        key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDcstB52WoNWkQvMLo1zGapsZRJIsTZrEqcg8265KsO/";
        signByDefault = true;
        signer = "/run/current-system/sw/bin/op-ssh-sign";
      };
      settings = {
        user.email = "mikastiv@outlook.com";
        user.name = "mikastiv";
        init.defaultBranch = "main";
        branch.sort = "-committerdate";
        tag.sort = "-taggerdate";
        blame.date = "relative";
        pull.rebase = true;
        push = {
          autoSetupRemote = true;
          followTags = true;
        };
        rebase = {
          autoStash = true;
          missingCommitsCheck = "warn";
        };
        rerere.enabled = true;
        "url \"git@github.com:\"".insteadOf = "gh:";
        "url \"git@codeberg.org:\"".insteadOf = "cb:";
        status = {
          showStash = true;
          showUntrackedFiles = "all";
        };
      };
    };
  };

  home.stateVersion = "25.05";
  programs.home-manager.enable = true;
}
