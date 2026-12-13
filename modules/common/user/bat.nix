{...}: {
  programs.bat = {
    enable = true;

    config = {
      pager = "never";
      theme = "Nord";
      style = "full";
      color = "auto"; # "always" colors piped output too: heredocs, `$(cat ...)` and agent tools get escape codes
      italic-text = "always";
    };
  };
}
