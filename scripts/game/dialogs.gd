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
		name = "Skrit", portrait = "skrit",
		lines = [
			"Awake, then. The raising worked, this time.",
			"The master waits in the [color=gold]West Room[/color].",
			"Go quickly. His patience is thinner than your bones.",
		],
	}],
	"rune_forge_activate": [
		{
			name = "Pale King", portrait = "king_shrouded",
			lines = [
				"The forge burns again.",
				"Your first act pleases me, [i]warrior of the night[/i].",
				"A blade worthy of reaping souls will be yours.",
			],
		},
		{
			name = "Vael", portrait = "vael",
			lines = ["...", "What do you require of me, my king?"],
		},
		{
			name = "Pale King", portrait = "king_shrouded",
			lines = [
				"Pass the gate. Your next task waits in [color=gold]Emberhold[/color].",
				"Do [shake rate=20 level=5]NOT[/shake] disappoint me.",
			],
		},
	],
	"ser_brannoc_intro": [{
		name = "Ser Brannoc", portrait = "death_knight",
		lines = [
			"Risen. Good. Do not mistake that for a gift.",
			"The pain will pass, as will your memory of dying. Both are unimportant.",
			"The king wants the [color=gold]rune forge[/color] awake. Light the braziers in this hall.",
		],
	}],
	"ser_brannoc_repeat": [{
		name = "Ser Brannoc", portrait = "death_knight",
		lines = [
			"Cold. You waste the king's time.",
			"[color=gold]Every brazier[/color]. Not only the near ones.",
		],
	}],
	"ser_brannoc_done": [{
		name = "Ser Brannoc", portrait = "death_knight",
		lines = [
			"The forge answers. You are useful after all.",
			"Obey the king's orders.",
		],
	}],
	"castle_exit_gate": [{lines = ["The gate is locked."]}],
	"mine_door_closed": [
		{
			name = "Vael", portrait = "vael",
			lines = ["[i](Something is scraping on the other side.)[/i]"],
		},
		{
			name = "Pale King", portrait = "king_shrouded",
			lines = [
				"Leave it. It is not time.", 
				"The ore in this mine will feed my forges,", 
				"and the road must belong to me first.",
			],
		},],
	"general_nothing_happens": [{lines = ["Nothing happens."]}],
}
