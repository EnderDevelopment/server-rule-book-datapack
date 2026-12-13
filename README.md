# Rule Book Datapack (Minecraft Datapack)

A lightweight server datapack for Minecraft that automatically hands every player a fully written in-game **Rule Book**. As soon as a player holds a written book named exactly "Rule Book", the datapack detects it every tick, replaces it with a finished five-page rule book with colored headings, gold title, and a level-up sound, and remembers that the player already received it. The rules are stored in a simple function file, so server owners can edit the text, colors, and page layout at any time without touching any code.

## Install

1. Download or copy the `rulebook-datapack` folder.
2. Place it into the target world's datapacks folder: `<world>/datapacks/rulebook-datapack` (on servers: `<level-name>/datapacks/`).
3. Run `/reload` in the world or restart the server.
4. If you use a Minecraft version other than 1.18.x, adjust `pack_format` in `pack.mcmeta`: 12 for 1.19, 15 for 1.20, 48 for 1.21.

## Use

1. In game, give yourself a plain written book:
   `/give @p written_book{display:{Name:'"Rule Book"'}} 1`
2. Hold the book in your main hand. Within a tick it is replaced with the finished Rule Book.
3. You will see a gold chat message and hear a level-up sound confirming you received it.
4. Each player receives the book only once (tracked with the `rulebook_done` tag).
5. To let a player receive it again, run: `/tag <player> remove rulebook_done`.
6. To edit the rules, open `data/rulebook/functions/give_rulebook.mcfunction` and change the text inside the `pages` list (JSON text components; keep quotes and `\n` line breaks escaped as shown).
7. To change the trigger, edit the name `"Rule Book"` in `tick.mcfunction` and the title/lore in `give_rulebook.mcfunction`. The name check is case-sensitive.

Files included:

- `pack.mcmeta` – pack metadata
- `data/minecraft/tags/functions/load.json` / `tick.json` – vanilla loop hooks
- `data/rulebook/functions/load.mcfunction` – sets up the detection scoreboard
- `data/rulebook/functions/tick.mcfunction` – per-tick detection of the named book
- `data/rulebook/functions/give_rulebook.mcfunction` – replaces the book and plays the effects

---

More Minecraft mod projects by EnderDevelopment: https://github.com/EnderDevelopment

Project page: https://dash.enderdevelopment.com/community/1efa3c9b-810f-48ff-9b5a-1c2ddba58075?utm_source=github&utm_medium=readme&utm_campaign=auto_publish&utm_content=1efa3c9b-810f-48ff-9b5a-1c2ddba58075
