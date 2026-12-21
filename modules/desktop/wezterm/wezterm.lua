local wezterm = require 'wezterm'
local config = {}

-- Utilise le nouveau système de config si disponible
if wezterm.config_builder then
  config = wezterm.config_builder()
end

config.automatically_reload_config = true

-- Les mises à jour passent par Nix, pas par WezTerm
config.check_for_updates = false

-- Shell par défaut : WezTerm utilise $SHELL (zsh, défini dans la config NixOS)

-- Police
config.font = wezterm.font 'JetBrains Mono'
config.font_size = 12.0

-- Curseur
config.default_cursor_style = 'SteadyBar'  -- Équivalent de "Beam"

-- Transparence et opacité
config.window_background_opacity = 0.7
config.text_background_opacity = 1.0

-- Pas de blur (WezTerm ne le supporte pas)

-- Décorations de fenêtre
config.window_decorations = "TITLE|RESIZE"  -- ou "TITLE | RESIZE" pour garder la barre de titre

-- Padding
config.window_padding = {
  left = 5,
  right = 5,
  top = 5,
  bottom = 5,
}

-- Onglets : configuration de l'apparence
config.enable_tab_bar = true
config.use_fancy_tab_bar = false  -- Barre d'onglets simple et intégrée
config.hide_tab_bar_if_only_one_tab = true

-- Couleurs de la barre d'onglets (optionnel, pour matcher le style transparent)
config.colors = {
  tab_bar = {
    background = 'rgba(0, 0, 0, 0.4)',
  }
}

-- Raccourcis clavier pour les onglets (optionnel mais recommandé)
config.keys = {
  -- Créer un nouvel onglet
  { key = 't', mods = 'CTRL|SHIFT', action = wezterm.action.SpawnTab 'CurrentPaneDomain' },
  -- Fermer l'onglet actuel
  { key = 'w', mods = 'CTRL|SHIFT', action = wezterm.action.CloseCurrentTab { confirm = true } },
  -- Naviguer entre les onglets
  { key = 'Tab', mods = 'CTRL', action = wezterm.action.ActivateTabRelative(1) },
  { key = 'Tab', mods = 'CTRL|SHIFT', action = wezterm.action.ActivateTabRelative(-1) },
  -- Aller directement à un onglet (1-9)
  { key = '1', mods = 'ALT', action = wezterm.action.ActivateTab(0) },
  { key = '2', mods = 'ALT', action = wezterm.action.ActivateTab(1) },
  { key = '3', mods = 'ALT', action = wezterm.action.ActivateTab(2) },
  { key = '4', mods = 'ALT', action = wezterm.action.ActivateTab(3) },
  { key = '5', mods = 'ALT', action = wezterm.action.ActivateTab(4) },
  { key = '6', mods = 'ALT', action = wezterm.action.ActivateTab(5) },
  { key = '7', mods = 'ALT', action = wezterm.action.ActivateTab(6) },
  { key = '8', mods = 'ALT', action = wezterm.action.ActivateTab(7) },
  { key = '9', mods = 'ALT', action = wezterm.action.ActivateTab(8) },
  
  -- Splits (bonus pour lazygit !)
  { key = 'd', mods = 'CTRL|SHIFT', action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' } },
  { key = 's', mods = 'CTRL|SHIFT', action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' } },
  -- Naviguer entre les splits
  { key = 'h', mods = 'CTRL|SHIFT', action = wezterm.action.ActivatePaneDirection 'Left' },
  { key = 'l', mods = 'CTRL|SHIFT', action = wezterm.action.ActivatePaneDirection 'Right' },
  { key = 'k', mods = 'CTRL|SHIFT', action = wezterm.action.ActivatePaneDirection 'Up' },
  { key = 'j', mods = 'CTRL|SHIFT', action = wezterm.action.ActivatePaneDirection 'Down' },
}

config.skip_close_confirmation_for_processes_named = {
  'bash',
  'sh',
  'zsh',
  'fish',
  'tmux',
  'nu',
  'cmd.exe',
  'pwsh.exe',
  'powershell.exe',
  'lazygit',
}

return config
