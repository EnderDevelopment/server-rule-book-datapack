# Runs every tick: detects a player holding a written book named "Rule Book"
# and replaces it with the full rule book (once per player).
scoreboard players set @a rulebook_check 0
execute as @a[nbt={SelectedItem:{id:"minecraft:written_book",tag:{display:{Name:'"Rule Book"'}}}}] run scoreboard players set @s rulebook_check 1
execute as @a[scores={rulebook_check=1},tag=!rulebook_done] run function rulebook:give_rulebook
