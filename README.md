# Knight on the Rise

A small pixel-art platformer made in Godot 4. Play as a knight and collect all 21 coins. Some sit on the lower bridges, others are tucked above the starting area, and the last stretch takes you up an elevator.

![The knight between two routes in the opening area, with coins above the grass ledges and along the lower bridge.](docs/screenshots/opening.png)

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
| ![The knight above a purple slime on a sandy stretch with palms and a crate.](docs/screenshots/slime-patrol.png) | ![A green lift beside a tall cliff at the “Ride it up!” sign.](docs/screenshots/elevator.png) |
| Jump over the purple slime or time a stomp as it passes beneath you. | Wait for the lift to come down, then ride it to the upper ledge. |

## Project files

The level layout is in [game.tscn](scenes/game.tscn). Player movement and jumping are in [player.gd](scripts/player.gd), slime patrols are in [slime.gd](scripts/slime.gd), and the coin counter is in [game_manager.gd](scripts/game_manager.gd).

## Asset credits

Sprite art by analogStudios_ and RottingPixels, music by Sofia Thirslund, sound effects by Asbjørn Thirslund, and the Pixel Operator font by Jayvee Enaguas. These assets come from [Brackeys’ Platformer Bundle](https://brackeysgames.itch.io/brackeys-platformer-bundle).
