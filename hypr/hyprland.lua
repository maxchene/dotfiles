-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/Start/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")

hl.config({
	ecosystem = {
		no_update_news = true,
	},
	cursor = {
		no_hardware_cursors = true,
	},
})

------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "0x0", scale = 1 })

-- NOTE: your old config used `source = home-monitors.conf` to pull in monitor
-- lines from a separate file. The Lua equivalent is `require`, but it expects
-- a Lua file (e.g. home-monitors.lua) containing hl.monitor({...}) calls.
-- You'll need to convert that file too (rename it and swap its `monitor=`
-- lines for hl.monitor({...}) calls), then uncomment the line below.
require("monitors/dual")

---------------------
---- MY PROGRAMS ----
---------------------

-- See https://wiki.hypr.land/Configuring/Basics/Variables/
local terminal = "kitty"
local fileManager = "nautilus"
local menu = "wofi --show drun"
local browser = "firefox"
local calculator = "gnome-calculator"

-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/
-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:

hl.on("hyprland.start", function()
	-- hl.exec_cmd(terminal)
	hl.exec_cmd("nm-applet &")
	-- hl.exec_cmd("waybar & hyprpaper & firefox")
	hl.exec_cmd("waybar & wpaperd -d & hypridle & swaync & systemctl --user start hyprpolkitagent")
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
	hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
	hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
	hl.exec_cmd("tuxedo-control-center --tray")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")

-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 20,

		border_size = 2,

		col = {
			active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},

		-- Set to true to enable resizing windows by clicking and dragging on borders and gaps
		resize_on_border = false,

		-- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
		allow_tearing = false,

		layout = "dwindle",
	},

	decoration = {
		rounding = 10,

		-- Change transparency of focused and unfocused windows
		active_opacity = 1.0,
		inactive_opacity = 1.0,

		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = "rgba(1a1a1aee)",
		},

		-- See https://wiki.hypr.land/Configuring/Basics/Variables/#blur
		blur = {
			enabled = true,
			size = 3,
			passes = 1,
			vibrancy = 0.1696,
		},
	},

	animations = {
		enabled = true,
	},
})

-- Default curves, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/ for more
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding = 0,
-- })
-- hl.window_rule({
--     name = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding = 0,
-- })

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
	dwindle = {
		preserve_split = true, -- You probably want this
	},
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
	master = {
		new_status = "master",
	},
})

----------------
---- MISC ----
----------------

hl.config({
	misc = {
		force_default_wallpaper = -1, -- Set to 0 or 1 to disable the anime mascot wallpapers
		disable_hyprland_logo = false, -- If true disables the random hyprland logo / anime girl background. :(
	},
	debug = {
		disable_logs = false,
	},
})

---------------
---- INPUT ----
---------------

hl.config({
	input = {
		kb_layout = "fr",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		follow_mouse = 1,

		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = false,
		},
	},
})

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/
-- hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
	name = "logitech-g305-1",
	sensitivity = 0.0,
	accel_profile = "flat",
})

---------------------
---- KEYBINDINGS ----
---------------------

-- See https://wiki.hypr.land/Configuring/Basics/Binds/
local mainMod = "SUPER" -- Sets "Windows" key as main modifier

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + W", hl.dsp.window.close())
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(calculator))
hl.bind(mainMod .. " + Escape", hl.dsp.exit())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(browser .. " --private-window"))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("spotify"))
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle
hl.bind(mainMod .. " + M", hl.dsp.window.fullscreen({ mode = 1 })) -- toggle window fullscreen aka monocle
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot -m window"))
hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd("hyprshot -m region"))
hl.bind(mainMod .. " + F5", hl.dsp.exec_cmd("wpaperctl next-wallpaper"))

-- Réapplique les règles moniteur et relance le rendu sans éteindre les écrans.
-- Répare un écran resté noir (rétroéclairage allumé, image noire) : les DP du
-- dock sont sur la NVIDIA (secondaire), le rendu Intel y est copié et cette
-- copie se perd parfois au hotplug ou après un cycle dpms.
-- Trace visible dans le log Hyprland : "[Lua] [monitors] force_renderer_reload".
local function reload_renderer()
	print("[monitors] force_renderer_reload")
	hl.dispatch(hl.dsp.force_renderer_reload())
end

-- Cycle dpms complet, un écran après l'autre (off -> on, puis écran suivant,
-- puis reload du rendu), pour forcer un nouveau modeset DRM quand le simple
-- reload ne suffit pas.
--
-- Pourquoi un écran à la fois : en coupant les deux ensemble, la NVIDIA n'a
-- plus aucune sortie active, aquamarine détruit le renderer secondaire puis
-- doit le recréer pendant que les deux liens DP du dock se renégocient en
-- même temps, et il arrive qu'un des deux Dell reste en "pas de signal" alors
-- que Hyprland le croit allumé (rien dans le log, d'où l'absence de
-- vérification possible). Séquentiel = un seul modeset à la fois, l'autre
-- écran garde le renderer en vie.
--
-- Pourquoi ces délais et ce verrou : "dpms off" ne coupe pas l'écran tout de
-- suite, Hyprland joue d'abord le fondu au noir (anim "fade", ~330 ms) puis
-- commit la désactivation. Si le "dpms on" arrive trop tôt, ou si on relance
-- un modeset (force_renderer_reload) pendant que le page-flip du réveil est
-- encore en attente, le backend DRM NVIDIA refuse le commit ("Cannot commit
-- when a page-flip is awaiting") et l'écran reste noir / Hyprland semble figé.
-- Un second appui pendant le cycle empile des timers et aggrave le problème,
-- d'où le verrou `dpms_cycle_running`.
local dpms_cycle_running = false

local function power_cycle_monitors()
	if dpms_cycle_running then
		print("[monitors] dpms cycle déjà en cours, appui ignoré")
		return
	end
	dpms_cycle_running = true

	local names = {}
	for _, m in ipairs(hl.get_monitors()) do
		if m.enabled then
			names[#names + 1] = m.name
		end
	end

	local function cycle(i)
		local name = names[i]
		if not name then
			-- filet de sécurité : tout rallumer, puis relancer le rendu
			hl.dispatch(hl.dsp.dpms({ action = "enable" }))
			reload_renderer()
			dpms_cycle_running = false
			return
		end
		print("[monitors] dpms cycle: off " .. name)
		hl.dispatch(hl.dsp.dpms({ action = "disable", monitor = name }))
		hl.timer(function()
			print("[monitors] dpms cycle: on " .. name)
			hl.dispatch(hl.dsp.dpms({ action = "enable", monitor = name }))
			hl.timer(function()
				cycle(i + 1)
			end, { timeout = 3000, type = "oneshot" })
		end, { timeout = 2000, type = "oneshot" })
	end
	cycle(1)
end

-- Appelées par hypridle via `hyprctl eval` (voir hypridle.conf), d'où les
-- globales. En config Lua, `hyprctl dispatch dpms on` (ancienne syntaxe)
-- échoue : sans ça, rien ne rallume ni ne répare les écrans au réveil.
--
-- monitors_wake : retour d'activité après l'extinction dpms de hypridle.
-- On rallume puis on relance le rendu, la copie Intel -> NVIDIA se perdant
-- parfois après un cycle dpms (écran noir, puis veille "pas de signal").
function monitors_wake()
	if dpms_cycle_running then
		return
	end
	dpms_cycle_running = true
	print("[monitors] wake: dpms on")
	hl.dispatch(hl.dsp.dpms({ action = "enable" }))
	hl.timer(function()
		reload_renderer()
		dpms_cycle_running = false
	end, { timeout = 3000, type = "oneshot" })
end

-- monitors_resume : sortie de veille système (suspend). Le simple reload ne
-- suffit pas toujours, on rejoue le cycle complet une fois la session DRM
-- réactivée (d'où le délai).
function monitors_resume()
	print("[monitors] resume: cycle dpms dans 3 s")
	hl.timer(power_cycle_monitors, { timeout = 3000, type = "oneshot" })
end

-- SUPER+F12 : reload du rendu seul (sans éteindre les écrans), c'est ce qui
-- répare un écran noir au hotplug. SUPER+SHIFT+F12 : cycle dpms complet.
hl.bind(mainMod .. " + F12", reload_renderer)
hl.bind(mainMod .. " + SHIFT + F12", power_cycle_monitors)

-- Au hotplug (dock), un commit DRM est parfois perdu ("Cannot commit when a
-- page-flip is awaiting") et un écran reste noir. On relance le rendu
-- automatiquement 2 s après le dernier écran ajouté (debounce : DP-3 et DP-4
-- arrivent à quelques centaines de ms d'écart, on ne veut qu'un seul reload).
local hotplug_generation = 0
hl.on("monitor.added", function()
	hotplug_generation = hotplug_generation + 1
	local generation = hotplug_generation
	hl.timer(function()
		if generation ~= hotplug_generation then
			return -- un autre écran est arrivé entre-temps, on laisse le dernier timer agir
		end
		reload_renderer()
	end, { timeout = 2000, type = "oneshot" })
end)

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9] (AZERTY row: & é " ' ( - è _ ç à)
-- NOTE: your original .conf had no key bound for switching TO workspace 10
-- (the `bind = $mainMod, , workspace, 10` line has an empty key field) —
-- that looks like a leftover/typo, since moving a window to workspace 10
-- IS bound to SUPER+SHIFT+à below. Preserved as-is; add a key here if you
-- meant to bind it.
hl.bind(mainMod .. " + ampersand", hl.dsp.focus({ workspace = 1 }))
hl.bind(mainMod .. " + eacute", hl.dsp.focus({ workspace = 2 }))
hl.bind(mainMod .. " + quotedbl", hl.dsp.focus({ workspace = 3 }))
hl.bind(mainMod .. " + apostrophe", hl.dsp.focus({ workspace = 4 }))
hl.bind(mainMod .. " + parenleft", hl.dsp.focus({ workspace = 5 }))
hl.bind(mainMod .. " + minus", hl.dsp.focus({ workspace = 6 }))
hl.bind(mainMod .. " + egrave", hl.dsp.focus({ workspace = 7 }))
hl.bind(mainMod .. " + underscore", hl.dsp.focus({ workspace = 8 }))
hl.bind(mainMod .. " + ccedilla", hl.dsp.focus({ workspace = 9 }))
-- (workspace 10 switch bind intentionally left unbound, see note above)

-- Move active window to a workspace with mainMod + SHIFT + [0-9]
hl.bind(mainMod .. " + SHIFT + ampersand", hl.dsp.window.move({ workspace = 1 }))
hl.bind(mainMod .. " + SHIFT + eacute", hl.dsp.window.move({ workspace = 2 }))
hl.bind(mainMod .. " + SHIFT + quotedbl", hl.dsp.window.move({ workspace = 3 }))
hl.bind(mainMod .. " + SHIFT + apostrophe", hl.dsp.window.move({ workspace = 4 }))
hl.bind(mainMod .. " + SHIFT + parenleft", hl.dsp.window.move({ workspace = 5 }))
hl.bind(mainMod .. " + SHIFT + minus", hl.dsp.window.move({ workspace = 6 }))
hl.bind(mainMod .. " + SHIFT + egrave", hl.dsp.window.move({ workspace = 7 }))
hl.bind(mainMod .. " + SHIFT + underscore", hl.dsp.window.move({ workspace = 8 }))
hl.bind(mainMod .. " + SHIFT + ccedilla", hl.dsp.window.move({ workspace = 9 }))
hl.bind(mainMod .. " + SHIFT + agrave", hl.dsp.window.move({ workspace = 10 }))

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s 10%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 10%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example windowrule v1
-- hl.window_rule({ name = "float-kitty", match = { class = "^(kitty)$" }, float = true })

-- Example windowrule v2
-- hl.window_rule({ name = "float-kitty", match = { class = "^(kitty)$", title = "^(kitty)$" }, float = true })

-- Ignore maximize requests from apps. You'll probably like this.
-- hl.window_rule({ name = "suppress-maximize-events", match = { class = ".*" }, suppress_event = "maximize" })

-- Fix some dragging issues with XWayland
-- hl.window_rule({
--     name = "fix-xwayland-drags",
--     match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
--     no_focus = true,
-- })

-- Spotify: slightly translucent window (whole window, blurred by decoration.blur)
hl.window_rule({ name = "spotify-opacity", match = { class = "^(Spotify)$" }, opacity = "0.9 0.9" })
