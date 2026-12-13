{
  config,
  lib,
  ...
}: {
  programs.zsh = {
    enable = true;

    # Keep legacy default (home dir); new default (XDG) arrives with stateVersion >= 26.05
    dotDir = config.home.homeDirectory;

    enableCompletion = false;

    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    initContent = lib.mkMerge [
      # Must precede the fzf integration so its ^I / ^R bindings land in the emacs keymap
      # (EDITOR=nvim would otherwise make zsh start in viins).
      (lib.mkOrder 100 "bindkey -e")
      (builtins.readFile ./initContent.sh)
    ];

    setOptions = [
      "EXTENDED_HISTORY"
      "HIST_EXPIRE_DUPS_FIRST"
      "HIST_REDUCE_BLANKS"
      "HIST_IGNORE_DUPS"
      "HIST_IGNORE_SPACE"
      "HIST_VERIFY"
      "INC_APPEND_HISTORY"
      "SHARE_HISTORY"
      "NO_BEEP"
      "NO_FLOW_CONTROL"
      # directories
      "AUTO_CD"
      "AUTO_PUSHD"
      "PUSHD_IGNORE_DUPS"
      "PUSHDMINUS"
      # completion
      "AUTO_MENU"
      "COMPLETE_IN_WORD"
      "ALWAYS_TO_END"
      # misc
      "MULTIOS"
      "LONG_LIST_JOBS"
      "INTERACTIVE_COMMENTS"
    ];
  };

  imports = [
    ./aliases.nix
  ];
}
