# Monster Haven · Godot 3D Lab

Explore a woodland clearing at dusk and find Mallow, a little mushroom monster hiding near a hollow stump. Two trails split around the central rocks and crates. The longer trail passes an animated skeleton lookout. The lanterns at the sanctuary gate mark your starting point.

## Run the scene

1. In Godot 4, import `project.godot` and wait for the models and textures to import. The project uses the Compatibility renderer.
2. Press **F6** with `scenes/clearing.tscn` open, or **F5** from anywhere in the project.

| Input | Action |
| --- | --- |
| WASD or arrow keys | Move |
| Shift | Sprint |
| Space | Jump |
| R | Return to the sanctuary gate |

The hooded keeper uses a capsule collider and switches between idle, walk, run, and jump animations as you play. The fixed-angle camera follows the player on a child rig and keeps its height during jumps. Crates, boulders, fences, trees, the skeleton lookout, and Mallow have solid colliders. A procedural dusk sky, directional moonlight, and local lantern lights set the scene. Approach Mallow to finish the exploration objective. The skeleton is an idle lookout for this lab. Escorting and enemy patrol AI belong to later labs.

## Lab asset inventory

| Resource | Project path | Animations verified in Godot | Source |
| --- | --- | --- | --- |
| Hooded Rogue · player | `assets/models/keeper/Rogue_Hooded.glb` | `Idle`, `Walking_A`, `Running_A`, `Jump_Full_Short` | [KayKit Adventurers](https://github.com/KayKit-Game-Assets/KayKit-Character-Pack-Adventures-1.0/tree/672074b73ba276876a19e8816ecdc5241817ab47) · CC0 |
| Skeleton Minion · enemy | `assets/models/patrol/Skeleton_Minion.glb` | `Idle_B`, `Walking_A`, `Taunt` | [KayKit Skeletons](https://github.com/KayKit-Game-Assets/KayKit-Character-Pack-Skeletons-1.0/tree/15b62b9bad122f72926c10fb14d622c73819fa54) · CC0 |
| Mallow · rescue creature | `assets/models/creature/mallow.glb` | `Idle`, `Hop` | Original rigged model made for this project |
| Grass, short grass, brick, and shared color map | `assets/models/props/` | Static models | [Kenney 3D Platformer starter kit](https://github.com/KenneyNL/Starter-Kit-3D-Platformer/tree/3fa8a04b1c01ab23db43123d4ce814a34c3fc7f0) · MIT |
| Trail meshes, trees, rocks, crates, fences, gate, and sign texture | `assets/models/props/route*.obj`, `scenes/clearing.tscn`, `assets/textures/haven-sign.png` | Static geometry | Made for this project |

Source license notices are in `assets/licenses/`. The KayKit models include their character textures. Kenney’s props share `assets/models/props/Textures/colormap.png`. The trees, fences, and other primitive props can be moved directly in the Godot scene editor.

The listed character clips were played and checked for changes to the imported skeleton poses in Godot 4.7.2. To inspect a clip in the editor, open the GLB as an inherited scene, select its `AnimationPlayer`, and play the clip.
