#!/usr/bin/env bash
set -euo pipefail

config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
theme_dir="$config_home/theme"
current_file="$theme_dir/current-theme"
choice="${1:-}"

case "$choice" in
  tokyo)
    name='Tokyo Night'; gtk_theme='Tokyonight-Dark'; appearance=dark
    read -r bg bg1 bg2 fg red orange yellow green aqua blue purple <<'COLORS'
#1a1b26 #16161e #414868 #c0caf5 #f7768e #ff9e64 #e0af68 #9ece6a #73daca #7aa2f7 #bb9af7
COLORS
    cyan='#89ddff'; gray='#565f89'; cursor='#c0caf5'; selection='#283457';
    palette=("#15161e" "#f7768e" "#9ece6a" "#e0af68" "#7aa2f7" "#bb9af7" "#7dcfff" "#a9b1d6" "#414868" "#f7768e" "#9ece6a" "#e0af68" "#7aa2f7" "#bb9af7" "#7dcfff" "#c0caf5")
    ;;
  everforest-dark)
    name='Everforest Dark'; gtk_theme='Everforest-Dark'; appearance=dark
    read -r bg bg1 bg2 fg red orange yellow green aqua blue purple <<'COLORS'
#2d353b #343f44 #475258 #d3c6aa #e67e80 #e69875 #dbbc7f #a7c080 #83c092 #7fbbb3 #d699b6
COLORS
    cyan="$aqua"; gray='#859289'; cursor="$fg"; selection="#414b50";
    palette=("#343f44" "#e67e80" "#a7c080" "#dbbc7f" "#7fbbb3" "#d699b6" "#83c092" "#d3c6aa" "#475258" "#e67e80" "#a7c080" "#dbbc7f" "#7fbbb3" "#d699b6" "#83c092" "#d3c6aa")
    ;;
  everforest-light)
    name='Everforest Light'; gtk_theme='Everforest-Light'; appearance=light
    read -r bg bg1 bg2 fg red orange yellow green aqua blue purple <<'COLORS'
#fdf6e3 #f4f0d9 #efebd4 #5c6a72 #f85552 #f57d26 #dfa000 #8da101 #35a77c #3a94c5 #df69ba
COLORS
    cyan="$aqua"; gray='#939f91'; cursor="$fg"; selection="#e6e2cc";
    palette=("#f4f0d9" "#f85552" "#8da101" "#dfa000" "#3a94c5" "#df69ba" "#35a77c" "#5c6a72" "#efebd4" "#f85552" "#8da101" "#dfa000" "#3a94c5" "#df69ba" "#35a77c" "#5c6a72")
    ;;
  gruvbox-dark)
    name='Gruvbox Material Dark'; gtk_theme='Gruvbox-Material-Dark'; appearance=dark
    read -r bg bg1 bg2 fg red orange yellow green aqua blue purple <<'COLORS'
#1d2021 #282828 #3c3836 #d4be98 #ea6962 #e78a4e #d8a657 #a9b665 #89b482 #7daea3 #d3869b
COLORS
    cyan="$aqua"; gray='#928374'; cursor="$fg"; selection="#3c3836";
    palette=("#282828" "#ea6962" "#a9b665" "#d8a657" "#7daea3" "#d3869b" "#89b482" "#d4be98" "#3c3836" "#ea6962" "#a9b665" "#d8a657" "#7daea3" "#d3869b" "#89b482" "#fbf1c7")
    ;;
  gruvbox-light)
    name='Gruvbox Material Light'; gtk_theme='Gruvbox-Light'; appearance=light
    read -r bg bg1 bg2 fg red orange yellow green aqua blue purple <<'COLORS'
#f2e5bc #f9f5d7 #ebdbb2 #654735 #c14a4a #c35e0a #b47109 #6c782e #4c7a5d #45707a #945e80
COLORS
    cyan="$aqua"; gray='#928374'; cursor="$fg"; selection="#ebdbb2";
    palette=("#f9f5d7" "#c14a4a" "#6c782e" "#b47109" "#45707a" "#945e80" "#4c7a5d" "#654735" "#ebdbb2" "#c14a4a" "#6c782e" "#b47109" "#45707a" "#945e80" "#4c7a5d" "#3c3836")
    ;;
  *) printf 'Unknown theme: %s\n' "$choice" >&2; exit 2 ;;
esac

mkdir -p "$theme_dir"
bg_red=$((16#${bg:1:2}))
bg_green=$((16#${bg:3:2}))
bg_blue=$((16#${bg:5:2}))
cat > "$theme_dir/current.css" <<CSS
@define-color base $bg;
@define-color mantle $bg1;
@define-color crust $bg;
@define-color text $fg;
@define-color subtext0 $gray;
@define-color surface0 $bg2;
@define-color surface1 $bg2;
@define-color overlay0 $gray;
@define-color blue $blue;
@define-color lavender $purple;
@define-color sky $cyan;
@define-color teal $aqua;
@define-color green $green;
@define-color yellow $yellow;
@define-color peach $orange;
@define-color red $red;
@define-color mauve $purple;
CSS
cat > "$theme_dir/current.rasi" <<RASI
* {
  background: $bg;
  window-background: rgba($bg_red, $bg_green, $bg_blue, 0.84);
  background-alt: $bg1;
  border: $bg2;
  foreground: $fg;
  selected: $blue;
  active: $green;
  urgent: $red;
}
RASI
cat > "$theme_dir/sway.conf" <<SWAY
set \$base $bg
set \$mantle $bg1
set \$text $fg
set \$blue $blue
set \$peach $orange
set \$overlay0 $gray

client.focused           \$blue     \$base        \$text      \$blue      \$blue
client.focused_inactive  \$mantle   \$base        \$text      \$mantle    \$mantle
client.unfocused         \$mantle   \$base        \$text      \$mantle    \$mantle
client.urgent            \$peach    \$base        \$peach     \$overlay0  \$peach
client.placeholder       \$base     \$base        \$text      \$overlay0  \$overlay0
client.background        \$base
SWAY
{
  printf 'background = %s\nforeground = %s\nselection-background = %s\nselection-foreground = %s\ncursor-color = %s\n\n' "$bg" "$fg" "$selection" "$fg" "$cursor"
  for i in "${!palette[@]}"; do printf 'palette = %d=%s\n' "$i" "${palette[$i]}"; done
} > "$theme_dir/ghostty.conf"
cat > "$theme_dir/tmux.conf" <<TMUX
set -g status-style "bg=default,fg=default"
set -g status-left "#[fg=$bg,bg=$blue,bold] #S #[bg=default] "
set -g status-right "#[fg=$blue]#{?pane_in_mode,COPY ,}#{?client_prefix,PREFIX ,}#[fg=$gray]#h "
set -g window-status-format "#[fg=$gray] #I:#W "
set -g window-status-current-format "#[fg=$blue,bold] #I:#W "
set -g pane-border-style "fg=$bg2"
set -g pane-active-border-style "fg=$blue"
set -g message-style "bg=$bg1,fg=$blue"
set -g message-command-style "bg=$bg1,fg=$blue"
set -g mode-style "bg=$blue,fg=$bg"
setw -g clock-mode-colour "$blue"
TMUX
printf '%s\n' "$choice" > "$current_file"

# Use the selected GTK theme when installed; otherwise keep GTK coherent on
# Adwaita and leave a clear indication that its matching theme pack is absent.
requested_gtk_theme="$gtk_theme"
gtk_theme_installed=false
for root in "$HOME/.themes" "$HOME/.local/share/themes" /usr/share/themes /usr/local/share/themes; do
  if [[ -d "$root/$gtk_theme" ]]; then
    gtk_theme_installed=true
    break
  fi
done
if [[ "$gtk_theme_installed" != true ]]; then
  gtk_theme=Adwaita
fi

# Keep GTK 3 applications and libadwaita applications in sync.
mkdir -p "$config_home/gtk-3.0"
printf '[Settings]\ngtk-theme-name=%s\ngtk-application-prefer-dark-theme=%d\n' "$gtk_theme" "$([[ "$appearance" == dark ]] && printf 1 || printf 0)" > "$config_home/gtk-3.0/settings.ini"
mkdir -p "$config_home/gtklock"
sed -i "s/^gtk-theme=.*/gtk-theme=$gtk_theme/" "$config_home/gtklock/config.ini"
if command -v gsettings >/dev/null 2>&1; then
  gsettings set org.gnome.desktop.interface gtk-theme "$gtk_theme" >/dev/null 2>&1 || true
  gsettings set org.gnome.desktop.interface color-scheme "prefer-$appearance" >/dev/null 2>&1 || true
fi

# pwvucontrol is sandboxed, so give it read-only access to the installed host
# themes and active GTK settings, and tell GTK which installed theme to load.
if command -v flatpak >/dev/null 2>&1; then
  flatpak override --user \
    --filesystem="$HOME/.themes:ro" \
    --filesystem="$HOME/.local/share/themes:ro" \
    --filesystem="$config_home/gtk-3.0:ro" \
    --filesystem="$config_home/gtk-4.0:ro" \
    --env="GTK_THEME=$gtk_theme" \
    com.saivert.pwvucontrol >/dev/null 2>&1 || true
fi

# GTK 4 themes that ship a gtk-4.0 stylesheet can style GTK 4 apps as well.
gtk4_theme_found=false
for root in "$HOME/.themes" "$HOME/.local/share/themes" /usr/share/themes /usr/local/share/themes; do
  source_dir="$root/$gtk_theme/gtk-4.0"
  if [[ -d "$source_dir" && -f "$source_dir/gtk.css" ]]; then
    gtk4_dir="$config_home/gtk-4.0"
    mkdir -p "$gtk4_dir"
    for item in gtk.css gtk-dark.css assets; do
      [[ -e "$source_dir/$item" ]] || continue
      ln -sfnT "$source_dir/$item" "$gtk4_dir/$item"
    done
    gtk4_theme_found=true
    break
  fi
done
if [[ "$gtk4_theme_found" != true ]]; then
  gtk4_dir="$config_home/gtk-4.0"
  for item in gtk.css gtk-dark.css assets; do
    [[ -L "$gtk4_dir/$item" ]] && rm -- "$gtk4_dir/$item"
  done
fi

# Recolor wlogout's glyph assets to use the active palette's accent colors.
for spec in "lock.svg:$cyan" "logout.svg:$purple" "suspend.svg:$aqua" \
            "hibernate.svg:$blue" "reboot.svg:$yellow" "shutdown.svg:$red"; do
  icon=${spec%%:*}
  color=${spec#*:}
  icon_file="$config_home/wlogout/icons/$icon"
  [[ -f "$icon_file" ]] && sed -E -i "s/fill=\"#[[:xdigit:]]{6}\"/fill=\"$color\"/g" "$icon_file"
done

# Regenerate the blurred lockscreen background with this palette's base color.
"$config_home/waybar/scripts/wallpaper.sh" apply >/dev/null 2>&1 || true

swaymsg reload >/dev/null 2>&1 || true
pkill -USR2 waybar 2>/dev/null || true
tmux source-file "$config_home/tmux/tmux.conf" 2>/dev/null || true
printf 'Applied %s. GTK theme: %s\n' "$name" "$gtk_theme" >&2
if [[ "$gtk_theme_installed" != true ]]; then
  printf 'Install the %s GTK pack to enable its custom GTK styling.\n' "$requested_gtk_theme" >&2
fi
