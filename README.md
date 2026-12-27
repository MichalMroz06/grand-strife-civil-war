
# ⚔️ Grand Strife: Civil War

<div align="center">

[![Game Engine](https://img.shields.io/badge/Engine-Godot%20%2F%20Custom-blueviolet?style=for-the-badge&logo=godotengine)](https://godotengine.org)
[![Genre](https://img.shields.io/badge/Genre-RPG%20%7C%20Survival-informational?style=for-the-badge)](https://en.wikipedia.org/wiki/Role-playing_video_game)
[![Status](https://img.shields.io/badge/Status-In%20Development-orange?style=for-the-badge)](https://github.com)
[![License: Non-Commercial](https://img.shields.io/badge/License-Non--Commercial-red.svg?style=for-the-badge)](LICENSE)

*A gritty 2D dark fantasy RPG and survival experience set in a crumbling medieval world consumed by civil war.*

</div>

---

## 📜 Table of Contents
- [About The Project](#-about-the-project)
- [Design Philosophy & Vision](#-design-philosophy--vision)
- [World & Lore](#-world--lore)
- [Core Gameplay Mechanics](#-core-gameplay-mechanics)
- [Technical Approach & Architecture](#-technical-approach--architecture)
- [Roadmap & Development Status](#-roadmap--development-status)
- [Getting Started](#-getting-started)
- [Project Structure](#-project-structure)
- [Contributing](#-contributing)
- [License](#-license)

---

## 🎯 About The Project

**Grand Strife: Civil War** is the inaugural title in the **Indie Grand Strife Series** — a passion-driven initiative focused on mastering independent game development pipelines, understanding market dynamics, and delivering deeply engaging narrative experiences. 

By leveraging a stylized **2D top-down perspective**, the project bypasses complex asset generation bottlenecks, focusing instead on sharp mechanical depth, atmospheric storytelling, and tight survival loops. Drawing from extensive personal fluency in RPG and survival systems, *Grand Strife* merges tactical resource management with unforgiving medieval combat.

---

## 🧠 Design Philosophy & Vision

> *"Constraint breeds creativity."*

* **Smart Scope Management:** Utilizing 2D graphics enables rapid iteration and complete artistic control without requiring professional illustration training.
* **Mechanical Fluency:** Built upon deeply understood pillars of classic RPG progression and modern survival loops.
* **Narrative-First Design:** Every feature, mechanic, and encounter is anchored directly to the lore and tone of the world.

---

## 🌑 World & Lore

The realm is bleeding. Set within an original, hand-crafted **dark medieval fantasy universe**, *Grand Strife* takes place in the aftermath of a shattered kingdom torn apart by dynastic war, brutal fractions, famine, and fanaticism. 

* **Written from the Ground Up:** Every faction, region, and historical event has been meticulously constructed to create a cohesive, oppressive atmosphere.
* **Character-Driven Narrative:** Characters are not mere quest-givers; they are designed first with psychological depth, motivations, and flaws, and then integrated seamlessly into the harsh realities of the world.

---

## 🛠️ Core Gameplay Mechanics

| System | Description |
| :--- | :--- |
| **Survival & Sustenance** | Manage hunger, fatigue, exposure, and injuries while traversing hostile territories. |
| **Tactical 2D Combat** | Positioning, stamina management, and weapon versatility dictate life and death. |
| **Dynamic relations** | Realations with other characters or organizations not only impact on costs but on many other things |
| **Dynamic Faction Standoffs** | Navigate shifting alliances in a war-torn civil landscape where choices alter regional stability. |
| **Medieval economy** | Game try to simulate medieval economy, which react on random events or player impact. |
| **Deep RPG Progression** | Skill trees, gear crafting, and consequential dialogue choices. |

---

## ⚙️ Technical Approach & Architecture

* **Engine:** Godot 4.7.1 for optimized, modularity and clean state management.
* **Asset Pipeline:** Scalable 2D spritesheet architecture with tile-based environment mapping.
* **Code Quality:** Adherence to clean code principles, ensuring maintainability as the project scales.

---

## 🗺️ Roadmap & Development Status

- [x] **Phase 1: Conceptualization & Lore Writing** (World-building, character design, core design document)
- [x] **Phase 2: Core Engine & Prototype Loop** (Movement, basic inventory, rudimentary survival systems)
- [ ] **Phase 3: Content Expansion** (Quest systems, advanced combat, initial region implementation)
- [ ] **Phase 4: Playtesting & Polish** (Balancing, bug fixing, community feedback integration)

---

## 🚀 Getting Started

Since the project is currently in early development, instructions for building from source will be updated as the repository matures.

```bash
# Clone the repository
git clone https://github.com/MichalMroz06/grand-strife-civil-war.git

# Navigate into the project directory
cd grand-strife-civil-war
```

**Note:**
Window settings could not be applied in default, cause of debbuging tools and embedded settings.

---

## 📁 Project Structure

- `addons` - Folder with extensions
- `assets` - Folder with 'raw' files, such as graphics, fonts
  - `audio` - Folder with audio for game
    - `licences` - Folder with licences for every audio file
    - `menu` - Folder with audio used in menu scenes
      - `soundtrack` - Folder with soundtrack audios files for menu
  - `backgrounds` - Folder with backgrounds for menu
  - `objects` - Folder with assets for various object such as tiles or player movement
    - `player` - Folder with assets for player movement, attack and many more
  - `ui` - Folder with UI graphics
    - `cursor` - Folder with cursor graphic
    - `elements` - Folder with ui elements assets
    - `fonts` - Folder with fonts
    - `hud` - Folder with assets used in hud
      - `bars` - Folder with graphic for bars
      - `icons` - Folder with icons
        - `effects` - Folder with effects icons
        - `items` - Folder with items icons
        - `stats` - Folder with stats icons
        - `time` - Folder with time icons
      - `placeholders` - Folder with various placeholders
- `common` - Folder with scripts, resources available in whole project
  - `autoload` - Folder with autoload scripts
  - `data` - Folder with data for various things, mostly saved in json files
    - `effects` - Folder with informations about effects
    - `items` - Folder with informations about items
  - `debug` - Folder with debug tools available globally
  - `resources` - Folder with resources used globally in project
  - `state_machine` - Folder with state machine handler, state class
  - `translations` - Folder with data to translate game (currently available languages: EN, PL)
  - `ui_themes` - Folder with themes for ui
- `scenes` - Folder with modular game elements
  - `prefabs` - Folder with scenes and other elements for various objects such as player and many more
    - `player` - Folder with scenes and logic for player
      - `components` - Folder with components for player such as health or stamina
      - `states` - Folder with state logic for player
  - `ui` - Folder with UI scenes and their logic
    - `menu_pages` - Folder with menu pages, such as `main_menu` or `settings`
      - `credits_lbls` - Folder with .md files for Credits section
      - `new_game_sections` - Folder with section used in new game page
      - `settings_sections` - Folder with section used in settings page
    - `player_hud` - Folder with scenes for player hud
    - `ui_elements` - Folder with new custom ui elements
  - `worlds` - Folder with playable leves
    - `tutorial` - Folder with tutorial files

---

## 📁 User Folder:

- `saves` - Folder with saves 
- `settings.cfg` - Config folder with saved settings. Created with default values if doesn't exist

---


## 🤝 Contributing

While *Grand Strife* is primarily a solo learning endeavor, feedback, bug reports, and suggestions are always welcome! Feel free to open an issue or start a discussion.

---

## 📄 License

This project is distributed under a **Custom Non-Commercial License**. See the [LICENSE](LICENSE) file for more information.

<div align="center">
  <p><i>Crafted with passion for indie gaming.</i></p>
</div>
