# Knight on the Rise

A small pixel-art platformer made in Godot 4. Play as a knight and collect all 21 coins. Some sit on the lower bridges, others are tucked above the starting area, and the last stretch takes you up an elevator.

[![Play in browser on itch.io](docs/play-button.svg)](https://nishik2811-cell.itch.io/knight-on-the-rise)

![The knight jumps toward a coin on the upper grass ledge while a green slime patrols the bridge below.](docs/screenshots/opening.png)

## Play locally

1. Clone this repository or choose **Code → Download ZIP** on GitHub and extract it.
2. Open the Godot Project Manager. This project was tested with **Godot 4.7.2**.
3. Choose **Import**, select the folder containing `project.godot`, and open the project.
4. Once Godot finishes importing the assets, press **F5** to play.

## Controls

| Action | Keys |
| --- | --- |
| Move left or right | A / D or ← / → |
| Jump | Space, W, or ↑ |
| Stomp a slime | Land on it from above to bounce |

The purple slime moves faster than the green ones. Touching a slime from the side or falling into a pit restarts the level and resets the coin counter.

## Along the route

| The slime patrol | The elevator |
| --- | --- |
| ![The knight drops from a crate toward a purple slime between two palm trees.](docs/screenshots/slime-patrol.png) | ![The knight rides the green elevator up the cliff with a slime waiting on the upper ledge.](docs/screenshots/elevator.png) |
| Jump over the purple slime or time a stomp as it passes beneath you. | Wait for the lift to come down, then ride it to the upper ledge. |

## Project files

The level layout is in [game.tscn](scenes/game.tscn). Player movement and jumping are in [player.gd](scripts/player.gd), slime patrols are in [slime.gd](scripts/slime.gd), and the coin counter is in [game_manager.gd](scripts/game_manager.gd).

## Asset credits

Sprite art by analogStudios_ and RottingPixels, music by Sofia Thirslund, sound effects by Asbjørn Thirslund, and the Pixel Operator font by Jayvee Enaguas. These assets come from [Brackeys’ Platformer Bundle](https://brackeysgames.itch.io/brackeys-platformer-bundle).
