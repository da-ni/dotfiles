-- Personal application and utility bindings loaded after Omarchy defaults.

-- TU Wien web apps replace Omarchy's default Signal, Email, and Music bindings.
hl.unbind("SUPER + SHIFT + G")
o.bind("SUPER + SHIFT + G", "Matrix", [[omarchy-launch-or-focus-webapp "matrix.tuwien" "https://matrix.tuwien.ac.at"]])

hl.unbind("SUPER + SHIFT + E")
o.bind("SUPER + SHIFT + E", "Email", [[omarchy-launch-or-focus-webapp "mail.tuwien" "https://mail.tuwien.ac.at"]])

hl.unbind("SUPER + SHIFT + ALT + E")
o.bind("SUPER + SHIFT + ALT + E", "Gmail", [[omarchy-launch-or-focus-webapp "gmail.com" "https://gmail.com"]])

hl.unbind("SUPER + SHIFT + M")
o.bind("SUPER + SHIFT + M", "Music", [[omarchy-launch-or-focus-webapp "YouTube Music" "https://music.youtube.com/"]])

-- Remote development.
hl.unbind("SUPER + SHIFT + RETURN")
o.bind("SUPER + SHIFT + RETURN", "Quartz SSH", "ghostty -e ssh quartz")

o.bind("SUPER + CTRL + ALT + RETURN", "Quartz Herdr", "ghostty -e herdr --remote quartz")

-- Atrium replaces Omarchy's Calculator (omacalc) binding.
hl.unbind("SUPER + SHIFT + Q")
o.bind("SUPER + SHIFT + Q", "Atrium", [[omarchy-launch-webapp "https://quartz.tailc1be0d.ts.net/"]])

-- AI and media web apps replace Omarchy's preinstalled choices.
hl.unbind("SUPER + SHIFT + A")
o.bind("SUPER + SHIFT + A", "Claude", [[omarchy-launch-or-focus-webapp "claude.com" "https://claude.com"]])

hl.unbind("SUPER + SHIFT + ALT + A")
o.bind("SUPER + SHIFT + ALT + A", "ChatGPT", [[omarchy-launch-or-focus-webapp "chatgpt.com" "https://chatgpt.com"]])

-- T3 Code replaces Omarchy's Activity (btop) binding. It ships as an AppImage
-- now, so launch it through its desktop entry instead of a `t3code` binary.
hl.unbind("SUPER + SHIFT + T")
o.bind("SUPER + SHIFT + T", "T3 Code", o.launch_sole("t3code", "gtk-launch t3code.desktop"))

hl.unbind("SUPER + SHIFT + N")
o.bind("SUPER + SHIFT + N", "Netflix", [[omarchy-launch-or-focus-webapp "netflix.com" "https://www.netflix.com/"]])

-- Use the Menu key for toggle recording instead of F9 push-to-talk.
-- Goes through omarchy-dictation, so it follows the default backend (Superwhisper).
hl.unbind("F9")
hl.unbind("Menu")
o.bind("Menu", "Toggle dictation", "omarchy-dictation toggle")

-- No push-to-talk: Omarchy binds holding Right Alt to dictation. Unbinding
-- removes both its press and release halves and gives Right Alt back to apps.
hl.unbind("ALT + Alt_R")

-- Workspace modes (layouts + pinned apps); replaces Omarchy's weather toggle on W.
hl.unbind("SUPER + CTRL + ALT + W")
o.bind("SUPER + CTRL + ALT + W", "Start work mode", "~/.local/bin/workspace-profile-auto work")
hl.unbind("SUPER + CTRL + ALT + P")
o.bind("SUPER + CTRL + ALT + P", "Private mode", "~/.local/bin/workspace-profile-auto private")

-- Dictation keys from before Alt + Space and Right Alt became the defaults.
-- Remove these lines to give the keys back to applications.
if o.dictation_installed and o.dictation_installed() then
  o.rebind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
end
