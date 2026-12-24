![Frostbound Logo](./assets/ui/logo_frostbound.png)

# Frostbound

A top-down 2D action-adventure made in Godot 4. You play Vael, a freshly raised undead knight serving the Pale King in a frozen north. Fight ghouls and archers, drag enemies to you with Grave Pull, light the braziers, wake the runeforge and open the castle gate.

**[Play it in your browser](https://www.joeytermeulen.com/games/frostbound)**, on desktop or phone.

> Work in progress. The current build is a short demo: a main menu, a castle map and a village map, a few enemy kinds, one ability, one sword upgrade, dialog with portraits and music.

## Controls

| Action            | Keys               |
| ----------------- | ------------------ |
| Move              | WASD or arrow keys |
| Sword attack      | Space              |
| Grave Pull (grip) | R                  |
| Interact          | F or Enter         |
| Pause             | P                  |

On a phone or tablet the game shows touch controls: a joystick on the left and attack, grip, interact and pause buttons on the right.

## Run it

1. Install [Godot](https://godotengine.org/download) 4.x (the project is set to 4.7, Compatibility renderer).
2. Clone the repo: `git clone https://github.com/JtMeulen/Frostbound.git`
3. Open Godot, choose Import, and select `project.godot`.
4. Press F5. The game starts on the main menu (`scenes/hud/main_menu.tscn`).

The web build is exported with the Web preset (threads off) and hosted on the link above.

## The demo loop

1. Light both braziers by standing next to them and pressing interact.
2. Use the runeforge to equip the frost sword.
3. Interact with the castle gate to open it.
4. Fight the ghouls and the archer on the way. Use Grave Pull to yank an enemy into sword range.

## Project layout

```
assets/        Art (knight parts, enemies, map props, maps, projectiles, UI)
scenes/
  effects/       Flame, heal burst, grip rune, hit point marker
  enemies/       Enemy base scene, ghoul, archer, bat, projectile
  environment/   Pillars, banners, bones, pines, inn
  hud/           HUD, dialog box, main menu, pause and game over screens
  interactables/ Base interactable, brazier, runeforge, castle gate, health pickup
  levels/        castle_intro.tscn, emberhold.tscn (painted map + collision + props)
  npcs/          NPC base scene, Skrit, Ser Brannoc
  player.tscn
scripts/
  enemies/       Enemy state machine, archer, projectile
  game/          Autoloads (Game, Story, TimeManager, Dialog, Audio), dialog data, menus, level and HUD scripts
  interactables/ Interactable base class and its subclasses
  npcs/          NPC base class and per-NPC dialog choice
  player/        Player movement, combat, Grave Pull
  recourses/     SwordData resource and the sword tiers
```

## How it is built

- **Autoloads:** `Game` (game over, restart, pause), `Story` (story flags, signal on change), `TimeManager` (hit freeze), `Dialog` (line-by-line dialog with name and portrait), `Audio` (one-shot sound effects).
- **Dialog:** all conversations live in `dialogs.gd` as units of speaker, portrait and lines, and are played with `Dialog.play(id)`.
- **Interactables:** subclasses of `Interactable` override `handle_interaction()`.
- **Enemies:** `Enemy` is a small state machine (idle, chase, windup, attack, pulled, hurt, dead). Ghoul and archer inherit from it.
- **Swords:** one `SwordData` resource per tier holds texture, damage range, crit chance and reach.
- **Maps:** painted maps with a `StaticBody2D` collision polygon along the floor-to-wall line, and y-sorted props.
- **Physics layers:** world, player, enemy, player_attack, enemy_hurtbox, interactable, enemy_attack, player_hurtbox, enemy_projectile.

## Roadmap

Planned work is tracked in a ticket board (Epics A to D for the demo, then a backlog and a post-demo roadmap). Next up: a scene manager and zone template, the trial hall with a mini boss, a music autoload, touch layout fixes, save and load, and more enemies and bosses.

## Credits

Art and audio are original (the music is synthesized). Fonts: Cinzel (SIL Open Font License). Built with the Godot engine.

## License

No license has been chosen yet, so all rights are reserved for now.
