{ self, ... }: {
  perSystem = { pkgs, ... }: {
    packages.kittyWrapped =
      let
        kittyConfig =
          (pkgs.formats.keyValue {
            mkKeyValue = key: value: "${key} ${toString value}";
          }).generate
            "kitty.conf"
            {
              # Font family and size
              font_family = self.willowispll.font-monospace;
              font_size = 11;

              # The basic colors
              foreground = self.willowispll.theme-palette.base05;
              background = self.willowispll.theme-palette.base00;
              selection_foreground = self.willowispll.theme-palette.base00;
              selection_background = self.willowispll.theme-palette.base06;

              # Cursor colors
              cursor = self.willowispll.theme-palette.base06;
              cursor_text_color = self.willowispll.theme-palette.base00;

              # Scrollbar colors
              scrollbar_handle_color = self.willowispll.theme-palette.base04;
              scrollbar_track_color = self.willowispll.theme-palette.base02;

              # URL color when hovering with mouse
              url_color = self.willowispll.theme-palette.base06;

              # Kitty window border colors
              active_border_color = self.willowispll.theme-palette.base07;
              inactive_border_color = self.willowispll.theme-palette.base03;
              bell_border_color = self.willowispll.theme-palette.base0A;

              # OS Window titlebar colors
              wayland_titlebar_color = "system";
              macos_titlebar_color = "system";

              # Tab bar colors
              active_tab_foreground = self.willowispll.theme-palette.base00;
              active_tab_background = self.willowispll.theme-palette.base0E;
              inactive_tab_foreground = self.willowispll.theme-palette.base05;
              inactive_tab_background = self.willowispll.theme-palette.base01;
              tab_bar_background = self.willowispll.theme-palette.base00;

              # Colors for marks (marked text in the terminal)
              mark1_foreground = self.willowispll.theme-palette.base00;
              mark1_background = self.willowispll.theme-palette.base07;
              mark2_foreground = self.willowispll.theme-palette.base00;
              mark2_background = self.willowispll.theme-palette.base0E;
              mark3_foreground = self.willowispll.theme-palette.base00;
              mark3_background = self.willowispll.theme-palette.base0C;

              # The 16 terminal colors
              color0 = self.willowispll.theme-palette.base03;
              color8 = self.willowispll.theme-palette.base04;
              color1 = self.willowispll.theme-palette.base08;
              color9 = self.willowispll.theme-palette.base08;
              color2 = self.willowispll.theme-palette.base0B;
              color10 = self.willowispll.theme-palette.base0B;
              color3 = self.willowispll.theme-palette.base0A;
              color11 = self.willowispll.theme-palette.base0A;
              color4 = self.willowispll.theme-palette.base0D;
              color12 = self.willowispll.theme-palette.base0D;
              color5 = self.willowispll.theme-palette.base0E;
              color13 = self.willowispll.theme-palette.base0E;
              color6 = self.willowispll.theme-palette.base0C;
              color14 = self.willowispll.theme-palette.base0C;
              color7 = self.willowispll.theme-palette.base05;
              color15 = self.willowispll.theme-palette.base07;

              # Close window instantly
              confirm_os_window_close = 0;
            };
      in
      pkgs.symlinkJoin {
        name = "kittyWrapped";
        paths = [ pkgs.kitty ];
        nativeBuildInputs = [ pkgs.makeBinaryWrapper ];

        postBuild = ''
          wrapProgram $out/bin/kitty \
            --add-flags "-c ${kittyConfig}"
        '';
      };
  };
}
