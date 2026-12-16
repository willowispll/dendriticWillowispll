{ self, ... }: {
  perSystem = { pkgs, ... }: {
    packages.niriWrapped =
      let
        niri = pkgs.niri.override {
          eudev = pkgs.libudev-zero;

          libinput = pkgs.libinput.override {
            udev = pkgs.libudev-zero;
            wacomSupport = false;
          };

          withSystemd = false;
        };

        niriConfig = pkgs.writeText "config.kdl" ''
          input {
              keyboard {
                  xkb {
                      layout "us,ru"
                      options "grp:win_space_toggle,compose:ralt,ctrl:nocaps"
                  }
              }
              touchpad {
                  tap
                  natural-scroll
              }
              mouse {

              }
              trackpoint {
                  off
              }
          }
          output "DP-3" {
              mode "1920x1080@165.003"
              scale 1
              transform "normal"
              position x=0 y=0
          }
          output "eDP-1" {
              mode "2160x1440@60.001"
              scale 1.25
              transform "normal"
              position x=0 y=0
          }
          layout {
              gaps 12
              center-focused-column "never"
              preset-column-widths {
                  proportion 0.33333
                  proportion 0.5
                  proportion 0.66667
              }
              default-column-width {
                  proportion 0.5
              }
              focus-ring {
                  off
              }
              border {
                  width 4
                  active-color "${self.willowispll.theme-palette.base0D}"
                  inactive-color "${self.willowispll.theme-palette.base00}"
                  urgent-color "${self.willowispll.theme-palette.base00}"
              }
              shadow {

              }
              struts {

              }
          }
          cursor {
              xcursor-theme "Adwaita"
              xcursor-size 8
          }
          spawn-at-startup "pipewire"
          spawn-at-startup "wireplumber"
          spawn-at-startup "pipewire-pulse"
          spawn-sh-at-startup "wbg /home/willowispll/wallpapersWillowispll/kyo.png"
          hotkey-overlay {
              skip-at-startup
          }
          prefer-no-csd
          screenshot-path null
          animations {

          }
          window-rule {
              opacity 0.9
              draw-border-with-background false
              clip-to-geometry true
              background-effect {
                  blur true
              }
          }
          binds {
              Mod+Shift+Slash {
                  show-hotkey-overlay
              }
              Mod+Return hotkey-overlay-title="Open a Terminal: kitty" {
                  spawn "kitty"
              }
              Mod+D hotkey-overlay-title="Run an Application: fuzzel" {
                  spawn "fuzzel"
              }
              Mod+O repeat=false {
                  toggle-overview
              }
              Mod+Q repeat=false {
                  close-window
              }
              Mod+Left {
                  focus-column-left
              }
              Mod+Down {
                  focus-window-down
              }
              Mod+Up {
                  focus-window-up
              }
              Mod+Right {
                  focus-column-right
              }
              Mod+Ctrl+Left {
                  move-column-left
              }
              Mod+Ctrl+Down {
                  move-window-down
              }
              Mod+Ctrl+Up {
                  move-window-up
              }
              Mod+Ctrl+Right {
                  move-column-right
              }
              Mod+Home {
                  focus-column-first
              }
              Mod+End {
                  focus-column-last
              }
              Mod+Shift+Left {
                  focus-monitor-left
              }
              Mod+Shift+Down {
                  focus-monitor-down
              }
              Mod+Shift+Up {
                  focus-monitor-up
              }
              Mod+Shift+Right {
                  focus-monitor-right
              }
              Mod+Shift+Ctrl+Left {
                  move-column-to-monitor-left
              }
              Mod+Shift+Ctrl+Down {
                  move-column-to-monitor-down
              }
              Mod+Shift+Ctrl+Up {
                  move-column-to-monitor-up
              }
              Mod+Shift+Ctrl+Right {
                  move-column-to-monitor-right
              }
              Mod+Page_Down {
                  focus-workspace-down
              }
              Mod+Page_Up {
                  focus-workspace-up
              }
              Mod+Ctrl+Page_Down {
                  move-column-to-workspace-down
              }
              Mod+Ctrl+Page_Up {
                  move-column-to-workspace-up
              }
              Mod+Shift+Page_Down {
                  move-workspace-down
              }
              Mod+Shift+Page_Up {
                  move-workspace-up
              }
              Mod+WheelScrollDown {
                  focus-column-right
              }
              Mod+WheelScrollUp {
                  focus-column-left
              }
              Mod+Ctrl+WheelScrollDown cooldown-ms=150 {
                  move-column-to-workspace-down
              }
              Mod+Ctrl+WheelScrollUp cooldown-ms=150 {
                  move-column-to-workspace-up
              }
              Mod+Shift+WheelScrollDown {
                  focus-workspace-down
              }
              Mod+Shift+WheelScrollUp {
                  focus-workspace-up
              }
              Mod+Ctrl+Shift+WheelScrollDown {
                  move-column-right
              }
              Mod+Ctrl+Shift+WheelScrollUp {
                  move-column-left
              }
              Mod+1 {
                  focus-workspace 1
              }
              Mod+2 {
                  focus-workspace 2
              }
              Mod+3 {
                  focus-workspace 3
              }
              Mod+4 {
                  focus-workspace 4
              }
              Mod+5 {
                  focus-workspace 5
              }
              Mod+6 {
                  focus-workspace 6
              }
              Mod+7 {
                  focus-workspace 7
              }
              Mod+8 {
                  focus-workspace 8
              }
              Mod+9 {
                  focus-workspace 9
              }
              Mod+Ctrl+1 {
                  move-column-to-workspace 1
              }
              Mod+Ctrl+2 {
                  move-column-to-workspace 2
              }
              Mod+Ctrl+3 {
                  move-column-to-workspace 3
              }
              Mod+Ctrl+4 {
                  move-column-to-workspace 4
              }
              Mod+Ctrl+5 {
                  move-column-to-workspace 5
              }
              Mod+Ctrl+6 {
                  move-column-to-workspace 6
              }
              Mod+Ctrl+7 {
                  move-column-to-workspace 7
              }
              Mod+Ctrl+8 {
                  move-column-to-workspace 8
              }
              Mod+Ctrl+9 {
                  move-column-to-workspace 9
              }
              Mod+BracketLeft {
                  consume-or-expel-window-left
              }
              Mod+BracketRight {
                  consume-or-expel-window-right
              }
              Mod+Comma {
                  consume-window-into-column
              }
              Mod+Period {
                  expel-window-from-column
              }
              Mod+R {
                  switch-preset-column-width
              }
              Mod+Shift+R {
                  switch-preset-column-width-back
              }
              Mod+Ctrl+Shift+R {
                  switch-preset-window-height
              }
              Mod+Ctrl+R {
                  reset-window-height
              }
              Mod+F {
                  maximize-column
              }
              Mod+Shift+F {
                  fullscreen-window
              }
              Mod+M {
                  maximize-window-to-edges
              }
              Mod+Ctrl+F {
                  expand-column-to-available-width
              }
              Mod+C {
                  center-column
              }
              Mod+Ctrl+C {
                  center-visible-columns
              }
              Mod+Minus {
                  set-column-width "-10%"
              }
              Mod+Equal {
                  set-column-width "+10%"
              }
              Mod+Shift+Minus {
                  set-window-height "-10%"
              }
              Mod+Shift+Equal {
                  set-window-height "+10%"
              }
              Mod+V {
                  toggle-window-floating
              }
              Mod+Shift+V {
                  switch-focus-between-floating-and-tiling
              }
              Mod+W {
                  toggle-column-tabbed-display
              }
              Print {
                  screenshot
              }
              Mod+Escape allow-inhibiting=false {
                  toggle-keyboard-shortcuts-inhibit
              }
              Mod+Shift+E {
                  quit
              }
          }
        '';
      in
      pkgs.symlinkJoin {
        name = "niriWrapped";
        paths = [ niri ];
        nativeBuildInputs = [ pkgs.makeBinaryWrapper ];
        meta.mainProgram = "niri";

        postBuild = ''
          wrapProgram $out/bin/niri \
            --set NIRI_CONFIG "${niriConfig}"

          if [ -x "$out/bin/niri-session" ]; then
            wrapProgram $out/bin/niri-session \
              --set NIRI_CONFIG "${niriConfig}"
          fi
        '';
      };
  };
}
