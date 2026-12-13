# Rule Book Datapack (Minecraft 1.18+)

A server datapack that hands every player a fully written **Rule Book** as soon
as they hold a written book named **"Rule Book"**.

## How it works

Players run the vanilla command with a book named "Rule Book":

```
/give @p written_book{display:{Name:'"Rule Book"'}} 1
```

The datapack checks every tick whether a player is holding a written book with
that exact name, and immediately replaces the empty book in their main hand
with the finished Rule Book (5 pages of rules, gold title, level-up sound).
Each player only receives it once (tracked with the `rulebook_done` tag).

## Installation

1. Take the `rulebook-datapack` folder and put it in the world's `datapacks`
   folder: `<world>/datapacks/rulebook-datapack` (for servers: `<level-name>/datapacks/`).
2. Run `/reload` in the world (or restart the server).
3. Players then run the `/give` command above and receive the Rule Book.

## Files

- `pack.mcmeta` – pack metadata (pack_format 9, Minecraft 1.18.x; for 1.19+ raise
  it: 12 for 1.19, 15 for 1.20, 48 for 1.21).
- `data/rulebook/functions/load.mcfunction` – sets up the detection scoreboard.
- `data/rulebook/functions/tick.mcfunction` – detects the named book every tick.
- `data/rulebook/functions/give_rulebook.mcfunction` – swaps in the Rule Book.
- `data/minecraft/tags/functions/load.json` / `tick.json` – hook the functions into
  the vanilla load/tick loops.

## Editing the rules

Open `give_rulebook.mcfunction` and edit the text inside the `pages` list. Each
entry is one book page, written in JSON text component format. Keep the
`\\n` line breaks and quotes escaped exactly as shown.

## Notes

- The name check is case-sensitive: it matches exactly `Rule Book`.
- If a player already got the book and you want them to be able to get it again,
  run `tag <player> remove rulebook_done`.
- To customise the trigger name, change `"Rule Book"` in `tick.mcfunction`
  (and the lore/title in `give_rulebook.mcfunction`).
