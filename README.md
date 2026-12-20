![Frostbound Logo](./assets/ui/logo_frostbound.png)

# Frostbound

A top-down 2D action-adventure made in Godot 4. You play Vael, a freshly raised undead knight serving the Pale King in a frozen north. Fight ghouls and archers, drag enemies to you with Grave Pull, light the braziers, wake the runeforge and open the castle gate.

> Work in progress. The current build is a short demo level: one castle map, three enemy kinds, one ability and one sword upgrade.

## Controls

| Action            | Keys               |
| ----------------- | ------------------ |
| Move              | WASD or arrow keys |
| Sword attack      | Space              |
| Grave Pull (grip) | R                  |
| Interact          | F or Enter         |

## Run it

1. Install [Godot](https://godotengine.org/download) 4.x (the project is set to 4.7, Compatibility renderer).
2. Clone the repo: `git clone https://github.com/JtMeulen/Frostbound.git`
3. Open Godot, choose Import, and select `project.godot`.
4. Press F5. The main scene is `scenes/levels/demo_level.tscn`.

## The demo loop

1. Light both braziers by standing next to them and pressing interact.
2. Use the runeforge to equip the frost sword.
3. Interact with the castle gate to open it.
4. Fight the ghouls and the archer on the way. Use Grave Pull to yank an enemy into sword range.

## Project layout

```
assets/        Art (knight parts, enemies, map props, maps, projectiles, UI)
scenes/
  enemies/       Enemy base scene, ghoul, archer, arrow, grip rune
  environment/   Pillars, banners, bones
  hud/           Health bar and game over screen
  interactables/ Base interactable, brazier, runeforge, castle gate
  levels/        demo_level.tscn (painted map + collision + props)
  player.tscn
scripts/
  enemies/       Enemy state machine, archer, projectile
  game/          Autoloads: Game, Story, TimeManager. Level and HUD scripts
  interactables/ Interactable base class and its subclasses
  player/        Player movement, combat, Grave Pull
  recourses/     SwordData resource and the sword tiers
```

## How it is built

- **Autoloads:** `Game` (game over, restart), `Story` (story flags, signal on change), `TimeManager` (hit freeze).
- **Interactables:** subclasses of `Interactable` override `handle_interaction()`.
- **Enemies:** `Enemy` is a small state machine (idle, chase, windup, attack, pulled, hurt, dead). Ghoul and archer inherit from it.
- **Swords:** one `SwordData` resource per tier holds texture, damage range, crit chance and reach.
- **Maps:** painted maps with a `StaticBody2D` collision polygon along the floor-to-wall line, and y-sorted props.
- **Physics layers:** world, player, enemy, player_attack, enemy_hurtbox, interactable, enemy_attack, player_hurtbox, enemy_projectile.

## Roadmap

Planned work is tracked in a ticket board (Epics A to D for the demo, then a backlog and a post-demo roadmap). Next up: pickups, audio and menus, the village zone, save and load, and more enemies and bosses.

## Credits

Art and audio are original. Fonts: Cinzel (SIL Open Font License). Built with the Godot engine.

## License

No license has been chosen yet, so all rights are reserved for now.
