{ pkgs, config, ... }:

let
  tmux2k = pkgs.tmuxPlugins.mkTmuxPlugin rec{
    pluginName = "2k";
    version = "2.2";
    src = pkgs.fetchFromGitHub {
      owner = "2KAbhishek";
      repo = "tmux2k";
      rev = version;
      hash = "sha256-HpNaHKY/vj6M7qkw7JrEOrWTQM37mHDbI6Yb3/hmRsc=";
    };
  };

in {
  programs.tmux = {
    enable = true;
    terminal = "screen-256color";
    baseIndex = 1;
    escapeTime = 0;
    historyLimit = 5000;
    keyMode = "vi";
    customPaneNavigationAndResize = true;
    plugins = with pkgs.tmuxPlugins; [
      resurrect
      better-mouse-mode # Saves scroll buffer
      {
        plugin = tmux2k;
        extraConfig = let
          colors = config.lib.stylix.colors.withHashtag;
        in ''
          set -g @tmux2k-red          '${colors.red}'
          set -g @tmux2k-light_red    '${colors.red}'
          set -g @tmux2k-dark_red     '${colors.red}'
          set -g @tmux2k-green        '${colors.green}'
          set -g @tmux2k-light_green  '${colors.green}'
          set -g @tmux2k-dark_green   '${colors.green}'
          set -g @tmux2k-blue         '${colors.blue}'
          set -g @tmux2k-light_blue   '${colors.blue}'
          set -g @tmux2k-dark_blue    '${colors.blue}'
          set -g @tmux2k-pink         '${colors.cyan}'
          set -g @tmux2k-light_pink   '${colors.cyan}'
          set -g @tmux2k-dark_pink    '${colors.cyan}'
          set -g @tmux2k-purple       '${colors.magenta}'
          set -g @tmux2k-light_purple '${colors.magenta}'
          set -g @tmux2k-dark_purple  '${colors.magenta}'
          set -g @tmux2k-yellow       '${colors.yellow}'
          set -g @tmux2k-light_yellow '${colors.yellow}'
          set -g @tmux2k-dark_yellow  '${colors.yellow}'
          set -g @tmux2k-orange       '${colors.orange}'
          set -g @tmux2k-light_orange '${colors.orange}'
          set -g @tmux2k-dark_orange  '${colors.orange}'

          set -g @tmux2k-black '${colors.base00}'
          set -g @tmux2k-white '${colors.base06}'


          set -g @tmux2k-refresh-rate 1

          set -g @tmux2k-icons-only true
          set -g @tmux2k-show-powerline false

          set -g @tmux2k-time-format "%a %y/%m/%d %R"

          set -g @tmux2k-left-plugins "storage ram cpu gpu"
          set -g @tmux2k-right-plugins "ping cpu-temp battery time"


          set -g @tmux2k-storage-colors  'black purple'
          set -g @tmux2k-ram-colors      'black yellow'
          set -g @tmux2k-cpu-colors      'black orange'
          set -g @tmux2k-gpu-colors      'black green'

          set -g @tmux2k-ping-colors     'black blue'
          set -g @tmux2k-cpu-temp-colors 'black pink'
          set -g @tmux2k-battery-colors  'black purple'
          set -g @tmux2k-time-colors     'black pink'


          set -g @tmux2k-storage-icon  "disk:"
          set -g @tmux2k-ram-icon      "RAM:"
          set -g @tmux2k-cpu-icon      "CPU:"
          set -g @tmux2k-gpu-icon      "GPU:"

          set -g @tmux2k-ping-icon     "ping:"
          set -g @tmux2k-cpu-temp-icon "🌡"
          set -g @tmux2k-battery-charging-icon "⚡︎"
          set -g @tmux2k-battery-missing-icon  " "
          set -g @tmux2k-battery-percentage-0  "▁"
          set -g @tmux2k-battery-percentage-1  "▃"
          set -g @tmux2k-battery-percentage-2  "▅"
          set -g @tmux2k-battery-percentage-3  "▇"
          set -g @tmux2k-battery-percentage-4  "█"
          set -g @tmux2k-time-icon ""
        '';
      }
    ];
    extraConfig = ''
      set -g focus-events on


      set -g status-position top
      set -g pane-border-status top
      set -g pane-border-format ""


      bind -n M-- split-window -v -c "#{pane_current_path}"
      bind -n M-= split-window -h -c "#{pane_current_path}"
      bind -n M-f resize-pane -Z

      bind -n M-H select-pane -L
      bind -n M-J select-pane -D
      bind -n M-K select-pane -U
      bind -n M-L select-pane -R

      bind -n C-M-H resize-pane -L 5
      bind -n C-M-J resize-pane -D 5
      bind -n C-M-K resize-pane -U 5
      bind -n C-M-L resize-pane -R 5

      bind -n M-C new-window
      bind -n M-n next-window
      bind -n M-p previous-window
      bind -n M-. last-window

      bind -n M-0 select-window -t 0
      bind -n M-1 select-window -t 1
      bind -n M-2 select-window -t 2
      bind -n M-3 select-window -t 3
      bind -n M-4 select-window -t 4
      bind -n M-5 select-window -t 5
      bind -n M-6 select-window -t 6
      bind -n M-7 select-window -t 7
      bind -n M-8 select-window -t 8
      bind -n M-9 select-window -t 9

      bind -n M-S-d detach-client

      bind -n M-? list-keys
      bind -n M-t clock-mode

      bind -n M-x copy-mode
      bind -n M-v paste-buffer
    '';
  };
}
