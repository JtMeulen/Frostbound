# ---------------------------------------------------------------
# BBCODE CHEAT SHEET (RichTextLabel needs bbcode_enabled = true)
#
# Style
#   [b]bold[/b]  [i]italic[/i]  [u]underline[/u]  [s]strike[/s]
#   [color=#ff5555]hex[/color]  [color=red]named[/color]
#   [font_size=36]big[/font_size]
#   [center]centered[/center]  [right]right aligned[/right]
#   [outline_size=4][outline_color=#000000]outlined[/outline_color][/outline_size]
#   [bgcolor=#40000080]highlight[/bgcolor]
#
# Effects
#   [shake rate=20 level=5]scared or angry[/shake]
#   [wave amp=30 freq=5]dreamy or ghostly[/wave]
#   [tornado radius=3 freq=2]chaotic[/tornado]
#   [pulse freq=1.0 color=#ffffff40]glowing[/pulse]
#   [rainbow freq=0.3 sat=0.8 val=1]magic[/rainbow]
#   [fade start=4 length=14]fading out[/fade]
# ---------------------------------------------------------------
class_name Dialogs

const CONVOS := {
	"skrit_intro": [{
		lines = [
			"Finally awake!",
			"My master is waiting for you in the [color=#e6a345]West Room[/color]."
			], 
		portrait = "skrit", 
		name = "Skrit"
	}],
	"rune_forge_activate": [
		{
			lines = [
				"You've lit the forge, warrior of the night.", 
				"You will be rewarded with a sword worthy of collecting souls.",
			], 
			#portrait = "Night King", 
			name = "Night King"
		},
		{
			lines = [
				"...",
				"What is expected of me?"
			], 
			portrait = "vael", 
			name = "Vael"
		},
		{
			lines = [
				"Go forth through the gate, and find your next objective in [color=#e6a345]Emberhold[/color].",
				"Do [shake rate=20 level=5]NOT[/shake] dissappoint me!"
			], 
			#portrait = "Night King", 
			name = "Night King"
		},
	],
	"castle_exit_gate": [
		{lines = ["This gate is locked."]}
	],
	"general_nothing_happens": [{
		lines = ["Nothing happens."]
	}],
}
