<a name="readme-top"></a>

<h1 align="center">
  <br> NoitaMaterialTemplate <br>
</h1>

<div align="center">
  <h4>
    <a href="#about">About</a> |
    <a href="#requirements">Requirements</a> |
    <a href="#installation">Installation</a> |
    <a href="#usage">Usage</a> |
    <a href="#file-structure">File structure</a> |
    <a href="#references">References</a> |
    <a href="#contributing">Contributing</a> |
    <a href="#license">License</a>
  </h4>
</div>

<br>

### :test_tube: A template for creating custom materials in Noita.

## Table of Contents

- [About](#about)
- [Requirements](#requirements)
- [Installation](#installation)
- [Usage](#usage)
- [File structure](#file-structure)
- [References](#references)
- [Contributing](#contributing)
- [License](#license)

## About

_NoitaMaterialTemplate_ is a project aimed at helping Noita modders create their own
custom materials. It provides a basic, commented template you can use as a starting
point.

As configured, it adds a **translucent liquid** based on water, in six colors.
The **color decides the effect** applied on contact: red burns, orange enrages,
yellow irradiates, green heals, blue soaks, purple teleports. When the mod is
enabled, a **glass flask** is spawned in front of the player, filled with the same
amount as a water potion, and the liquid **changes color (and effect) every
second**. The liquid also **reacts with water (turning to lava) and with lava
(turning to water)**.

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>

### Features

- A custom liquid material inheriting from water, with six color variants.
- Each color applies a different `status_effects` on contact (color -> effect).
- Reactions: mixes with water into lava, and with lava into water.
- Spawns a glass flask (1000 units, like water) that cycles color on the ground and locks to a finite, single color once picked up.

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>

## Requirements

1. A good text editor (e.g., VSCode, Notepad++, Sublime Text, Vim)
2. A reliable image editor (e.g., Aseprite, GIMP, Paint.net, Photoshop) - only needed
   if you want to give your material a texture.

- First of all, if you want to create a mod for the game Noita, you'll need to start
  by extracting the game's data files by following the procedure outlined at this
  link: https://noita.fandom.com/wiki/Modding#Getting_Started

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>

## Installation

1. Copy or clone this folder into your `Noita/mods/` folder.
2. Launch Noita, open the Mods menu, and enable `NoitaMaterialTemplate`.
3. Start a new game: a color-changing flask spawns next to the player.

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>

## Usage

A step-by-step tutorial is available in the project [Wiki](../NoitaMaterialTemplate.wiki)
(Project Structure, Material Definition, Graphics and Effects, Reactions, Spawning and Interaction).

1. Edit `files/materials/custom_materials.xml` to change the material:
   - `_parent` - the material to inherit from (here, `water`).
   - `status_effects` - the effect applied on contact (one per color variant).
   - `<Graphics color="AARRGGBB">` - the translucent tint (lower alpha = more transparent).
   - `wang_color` - must be unique per material.
   - `<Reaction>` - how the liquid transforms when it meets another material.
2. Edit `init.lua` to change how the material is registered, named, spawned, how
   much it is filled with (`FILL_AMOUNT`), and how fast it cycles colors
   (`CYCLE_INTERVAL_FRAMES`).
3. To map a color to a different effect, change its `status_effects` to any id from
   `data/scripts/status_effects/status_list.lua`.

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>

## File structure

```
NoitaMaterialTemplate/
├── data/                       (empty; only for overriding base game files)
├── files/
│   └── materials/
│       └── custom_materials.xml    the material definitions (edit this)
├── init.lua                    registers the materials, spawns the flask, cycles colors
├── mod.xml                     mod metadata
├── LICENSE
└── README.md
```

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>

## References

- The modding section of the Noita wiki: https://noita.fandom.com/wiki/Modding
- Making a custom material: https://noita.fandom.com/wiki/Modding:_Making_a_custom_material
- Reference material: `data/materials.xml` (see `magic_liquid_hp_regeneration`)
- Lua API documentation: `tools_modding/lua_api_documentation.txt`

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>

## Contributing

To contribute:
1. Fork the repository.
2. Create a new branch: git checkout -b [branch-name].
3. Make your changes and commit them: git commit -m '[commit-message]'.
4. Push to the original branch: git push origin [project-name]/[location].
5. Create the pull request.

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>

## License

The tutorial text in this project is released under the [MIT license](/LICENSE) © [NoitaModSDK](https://github.com/NoitaModSDK).

**Note:** The material and entity code is taken directly from the game files and is not
covered under this license. All rights for the game code belong to the original
creators of Noita.

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>

## Disclaimer

- This project is a fan-made tool and is not officially associated with or endorsed by © [Nolla Games](https://nollagames.com/), the creators of Noita.

<p align="right"><a href="#readme-top">~~~~~ back to top ~~~~~</a></p>
