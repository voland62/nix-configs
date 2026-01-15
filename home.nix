{ config, pkgs, ... }:

{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "dev";
  home.homeDirectory = "/home/dev";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "25.05"; # Please read the comment before changing.

  nixpkgs.config.allowUnfree = true;


  home.packages = with pkgs; [


    htop
    git
    # emacs
    ripgrep
    libcanberra-gtk3
    
    gimp3-with-plugins
    inkscape-with-extensions
    n8n

    libreoffice-fresh
    hunspell
    hunspellDicts.uk_UA    

    unrar

    gnomeExtensions.workspace-matrix

    nixgl.nixGLIntel
    nixgl.nixVulkanIntel
    
    # (nixgl.nixGL blender)
    
    # google-chrome # not works due to sandboxing issues
    # ungoogled-chromium  # not works due to sandboxing issues
    # vscode  # not works due to sandboxing issues
    # vscodium  # not works due to sandboxing issues
    # blender # some error on start... may be build by myself?
    

    # # It is sometimes useful to fine-tune packages, for example, by applying
    # # overrides. You can do that directly here, just don't forget the
    # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
    # # fonts?
    # (pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')
  ];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/dev/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    # EDITOR = "emacs -nw";
  };

  # programs.bash.enable = true; # we need this for home.shellAliases to work
  home.shellAliases = {
    # cdop = "cd ~/work/a4753/op/nix/"; # bash.enable first. But it says something about backup... TODO
    # For now I just put alias in ~/.bashrc
  };
  

  
  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  programs.git = {
    enable = true;
    settings.core.editor = "emacs -nw";
    settings.user = {
       name = "Andrii Znukov";
       email = "a.zhukov@mil.ua";
    };
  };


  
  programs.emacs = {
      enable = true;
      package = pkgs.emacs-gtk;
      extraPackages = epkgs: [
        
        epkgs.magit
        epkgs.dracula-theme
	      epkgs.nix-mode
  
      ];
  };

  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    nix-direnv.enable = true; # This handles the "hard" part automatically
  };

  services.emacs.enable = true;


  dconf.settings = {
    # Disable dynamic workspaces so the grid stays fixed
    # "org/gnome/mutter" = {  dynamic-workspaces = false;};

    # Set the number of workspaces to match your grid (6 * 2 = 12)
    # "org/gnome/desktop/wm/preferences" = { num-workspaces = 12;};

    # Ensure the extension is actually enabled
    "org/gnome/shell" = {
      enabled-extensions = [
        "wsmatrix@martin.zurowietz.de"
        # ... add your other enabled extensions here ...
      ];
    };
  };

  
  # programs.libreoffice-fresh = {
  #   enable = true;
  #   package = pkgs.libreoffice-fresh;
  #   extraPackages = with pkgs; [
  #     hunspell
  #     hunspellDicts.uk_UA
  #   ];
  # };
  
  # services.n8n = {
  #   enable = true;
  #   # defaultCacheTtl = 1800;
  #   # enableSshSupport = true;
  # };


}
