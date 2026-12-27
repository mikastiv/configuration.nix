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
  home.username = "${username}";
  home.homeDirectory = "/home/${username}";
  home.backupFileExtension = "backup";
  home.overwriteBackup = true;

  home.file = {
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
  };

  home.sessionPath = [ ];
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
    heroic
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
    inputs.flectar-mail.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  programs = {
    bat.enable = true;
    fastfetch.enable = true;
    jq.enable = true;
    lazygit.enable = true;
    man.enable = true;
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

    discord = {
      enable = true;
      package = pkgs-unstable.discord;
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

    nh = {
      enable = true;
      clean.enable = true;
      clean.extraArgs = "--keep 10 --keep-since 5d";
      flake = "/home/${username}/.flake";
    };

    eza = {
      enable = true;
      icons = "auto";
      git = true;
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
        ls = "eza";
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
      signing = {
        format = "ssh";
        key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDcstB52WoNWkQvMLo1zGapsZRJIsTZrEqcg8265KsO/";
        signByDefault = true;
        signer = "/run/current-system/sw/bin/op-ssh-sign";
      };
      ignores = [ "*.swp" ];
      settings = {
        user = {
          email = "mikastiv@outlook.com";
          name = "mikastiv";
        };
        init.defaultBranch = "main";
        branch.sort = "-committerdate";
        tag.sort = "-taggerdate";
        blame.date = "relative";
        log = {
          abbrevCommit = true;
          graphColors = "blue,yellow,cyan,magenta,green,red";
        };
        pull = {
          rebase = true;
          default = "current";
        };
        push = {
          autoSetupRemote = true;
          default = "current";
          followTags = true;
        };
        rebase = {
          autoStash = true;
          missingCommitsCheck = "warn";
        };
        rerere.enable = true;
        core = {
          compression = 9;
          whitespace = "trailing-space,space-before-tab";
          preloadindex = true;
        };
        "url \"git@github.com:\"".insteadOf = "gh:";
        "url \"git@codeberg.org:\"".insteadOf = "cb:";
        status = {
          branch = true;
          showStash = true;
          showUntrackedFiles = "all";
        };
      };
    };
  };

  home.stateVersion = "25.05";
  programs.home-manager.enable = true;
}
