{ ... }:
{

  programs.lazygit = {
    enable = true;
    settings = {
      git = {
        diffRenderers = [ { command = "delta --paging=never --diff-args=\"--ignore-all-space\""; } ];
        disableForcePushing = true;
      };
      gui = {
        language = "en";
        mouseEvents = false;
        sidePanelWidth = 0.3;
        mainPanelSplitMode = "flexible"; # one of "horizontal" | "flexible" | "vertical"
        showFileTree = false; # ` to toggle
        nerdFontsVersion = "3";
        commitHashLength = 6;
        showDivergenceFromBaseBranch = "arrowAndNumber";
        skipRewordInEditorWarning = true;
      };
      quitOnTopLevelReturn = true;
      disableStartupPopups = true;
      promptToReturnFromSubprocess = false;
      os = {
        editPreset = "nvim";
      };
      keybinding = {
        files = {
          stashAllChanges = "<c-a>"; # instead of just 's' which I typod for 'c'
        };
        universal = {
          prevItem = [ "e" ];
          nextItem = [ "n" ];
          scrollUpMain = [ "<up>" ]; # main panel scroll up
          scrollDownMain = [ "<down>" ]; # main panel scroll down
          nextMatch = "j";
          prevMatch = "J";
          new = "<c-a>";
          edit = "<c-r>";
        };
      };
      # https://github.com/jesseduffield/lazygit/blob/master/docs/Custom_Command_Keybindings.md
      customCommands = [
        {
          key = "H";
          context = "commits";
          # or use "y u" to copy the url
          command = "gh browse {{.SelectedLocalCommit.Hash}}";
        }
      ];
      update.method = "never";
    };
  };
}
