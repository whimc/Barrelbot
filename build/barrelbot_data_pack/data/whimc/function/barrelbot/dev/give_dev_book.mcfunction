# Book page numbers start at one. Keep the Contents and return links in sync.
give @s written_book[minecraft:custom_name={text:'Barrelbot Dev Book',color:'#FFAA00',bold:true,italic:false},minecraft:custom_data={barrelbot_dev_book:true},minecraft:written_book_content={title:'Barrelbot Dev Book',author:'WHIMC',pages:[\
  {text:"Contents\n",extra:[\
    {"text":"Features\n","color":"blue","click_event":{"action":"change_page","page":2}},\
    {"text":"Puzzle\n","color":"blue","click_event":{"action":"change_page","page":3}},\
    {"text":"Instructions\n","color":"blue","click_event":{"action":"change_page","page":4}},\
    {"text":"Clone\n","color":"blue","click_event":{"action":"change_page","page":5}},\
    {"text":"Blocks\n","color":"blue","click_event":{"action":"change_page","page":6}},\
    {"text":"More Instructions\n","color":"blue","click_event":{"action":"change_page","page":7}},\
    {"text":"Puzzle Goals\n","color":"blue","click_event":{"action":"change_page","page":8}},\
    {"text":"Maintenance\n","color":"blue","click_event":{"action":"change_page","page":9}}]},\
  {text:"Features\n",extra:[\
    {"text":"Puzzle Wand\n","color":"blue","click_event":{"action":"run_command","command":"/loot give @s loot whimc:edit_wand"}},\
    {"text":"Spawn Bot\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/spawn_bot"}},\
    {"text":"Convert to Dispenser\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/convert_to_dispenser"}},\
    {"text":"Convert to Barrel\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/convert_to_barrel"}},\
    {"text":"Create Function\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/create_function"}},\
    {"text":"Link Function Item\n","color":"blue","click_event":{"action":"copy_to_clipboard","value":"/function whimc:barrelbot/dev/link_function_item"},"hover_event":{"action":"show_text","value":"Copy, hold the renamed item near the function, then paste in chat and run"}},\
    {"text":"Get Blocks\n","color":"blue","click_event":{"action":"change_page","page":6}},\
    {"text":"Contents\n","color":"blue","click_event":{"action":"change_page","page":1}}]},\
  {text:"Puzzle\n",extra:[\
    {"text":"Link to Puzzle\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/link_puzzle"}},\
    {"text":"Create Puzzle\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/spawn_manager"}},\
    {"text":"Set Success Condition\n","color":"blue","click_event":{"action":"change_page","page":8}},\
    {"text":"Set Puzzle Items\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/lock_puzzle_items"}},\
    {"text":"Reset All Puzzles\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/reset_all_puzzles"}},\
    {"text":"Toggle Edit Mode\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/toggle_edit_mode"}},\
    {"text":"Inspect Puzzle\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/inspect_puzzle"}},\
    {"text":"Contents\n","color":"blue","click_event":{"action":"change_page","page":1}}]},\
  {text:"Instructions\n",extra:[\
    {"text":"Move Down\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/instructions/move_down/give"}},\
    {"text":"Move Forward\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/instructions/move_forward/give"}},\
    {"text":"Turn Left\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/instructions/turn_left/give"}},\
    {"text":"Turn Right\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/instructions/turn_right/give"}},\
    {"text":"Counter Loop\n","color":"blue","click_event":{"action":"copy_to_clipboard","value":"/function whimc:barrelbot/instructions/loop/counter/give {cycles:3}"},"hover_event":{"action":"show_text","value":"Copy, edit in chat and run"}},\
    {"text":"While Loop\n","color":"blue","click_event":{"action":"copy_to_clipboard","value":"/function whimc:barrelbot/instructions/loop/while/give {condition:\"if block ^ ^ ^1 air\",description:\"Air ahead\"}"},"hover_event":{"action":"show_text","value":"Copy, edit in chat and run"}},\
    {"text":"Infinite Loop\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/instructions/loop/give_infinite"}},\
    {"text":"If Statement\n","color":"blue","click_event":{"action":"copy_to_clipboard","value":"/function whimc:barrelbot/instructions/if/give {condition:\"if block ^ ^ ^1 air\",description:\"Air ahead\"}"},"hover_event":{"action":"show_text","value":"Copy, edit in chat and run"}},\
    {"text":"End Code Block\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/instructions/end_code_block/give"}},\
    {"text":"More Instructions\n","color":"blue","click_event":{"action":"change_page","page":7}},\
    {"text":"Contents\n","color":"blue","click_event":{"action":"change_page","page":1}}]},\
  {text:"Clone\n",extra:[\
    {"text":"Preview Puzzle\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/clone/preview_puzzle"}},\
    {"text":"Paste Puzzle\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/clone/paste_puzzle"}},\
    {"text":"Cascade Clone\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/cascade_clone"}},\
    {"text":"Preview Cascade\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/clone/preview_cascade"}},\
    {"text":"Paste Cascade\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/clone/paste_cascade"}},\
    {"text":"Review Updates\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/review_updates"}},\
    {"text":"Propagate Changes\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/propagate_changes"}},\
    {"text":"Undo Last Clone\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/clone/undo"}},\
    {"text":"Clone Status\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/clone_status"}},\
    {"text":"Puzzle Registry\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/dev/puzzle_registry_status"}},\
    {"text":"Contents\n","color":"blue","click_event":{"action":"change_page","page":1}}]},\
  {text:"Blocks\n",extra:[\
    {"text":"Puzzle Button\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/block/puzzle_button/give"}},\
    {"text":"Barrelbot\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/block/barrelbot/give"}},\
    {"text":"Dispenser Bot\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/block/dispenser_bot/give"}},\
    {"text":"Function\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/block/function/give"}},\
    {"text":"Instructor\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/block/instructor/give"}},\
    {"text":"Contents\n","color":"blue","click_event":{"action":"change_page","page":1}}]},\
  {text:"More Instructions\n",extra:[\
    {"text":"Climb\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/instructions/climb/give"}},\
    {"text":"Grab Block\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/instructions/grab_cake/give"}},\
    {"text":"Grab Any Block\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/instructions/grab/give"}},\
    {"text":"Drop Block\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/instructions/place/give"}},\
    {"text":"Place Block\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/instructions/place_block/give"}},\
    {"text":"Mine Ice\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/instructions/mine_ice/give"}},\
    {"text":"Death Ray\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/instructions/death_ray/give"}},\
    {"text":"If Block Ahead\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/instructions/if_block/give"}},\
    {"text":"If Block NOT Ahead\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/instructions/if_not_block/give"}},\
    {"text":"Stacked Counter\n","color":"blue","click_event":{"action":"run_command","command":"/function whimc:barrelbot/instructions/counter_loop/give"}},\
    {"text":"Contents\n","color":"blue","click_event":{"action":"change_page","page":1}}]},\
  {text:"Puzzle Goals\n",extra:[\
    {"text":"Touch Green\n","color":"blue","click_event":{"action":"run_command","command":"/execute if function whimc:barrelbot/dev/require_linked_puzzle as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,predicate=whimc:barrelbot/match_id,limit=1] on passengers run data modify entity @s data.success_function set value touch_green"},"hover_event":{"action":"show_text","value":"Apply to the linked puzzle"}},\
    {"text":"Touch Observer\n","color":"blue","click_event":{"action":"run_command","command":"/execute if function whimc:barrelbot/dev/require_linked_puzzle as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,predicate=whimc:barrelbot/match_id,limit=1] on passengers run data modify entity @s data.success_function set value touch_observer"},"hover_event":{"action":"show_text","value":"Apply to the linked puzzle"}},\
    {"text":"Defer to Barrelbots\n","color":"blue","click_event":{"action":"run_command","command":"/execute if function whimc:barrelbot/dev/require_linked_puzzle as @e[type=text_display,tag=whimc.barrelbot.puzzle_manager,predicate=whimc:barrelbot/match_id,limit=1] on passengers run data modify entity @s data.success_function set value defer"},"hover_event":{"action":"show_text","value":"Apply to the linked puzzle"}},\
    {"text":"\nSet each bot’s goal with the wand."},\
    {"text":"Contents\n","color":"blue","click_event":{"action":"change_page","page":1}}]},\
  {text:"Maintenance\n",extra:[\
    {"text":"Back up first. Copy a command, then paste in chat.\n"},\
    {"text":"Repair Barrelbot\n","color":"blue","click_event":{"action":"copy_to_clipboard","value":"/execute positioned ~ ~-1 ~ run function whimc:barrelbot/dev/repair_barrelbot_here"},"hover_event":{"action":"show_text","value":"Stand on the barrel and paste this command"}},\
    {"text":"Repair Bounds\n","color":"blue","click_event":{"action":"copy_to_clipboard","value":"/function whimc:barrelbot/dev/repair_puzzle_bounds"},"hover_event":{"action":"show_text","value":"Reset linked bounds and refresh Instructor items"}},\
    {"text":"Delete Bot\n","color":"blue","click_event":{"action":"copy_to_clipboard","value":"/function whimc:barrelbot/dev/delete_bot"},"hover_event":{"action":"show_text","value":"Delete the nearest bot"}},\
    {"text":"Delete Function\n","color":"blue","click_event":{"action":"copy_to_clipboard","value":"/function whimc:barrelbot/dev/delete_function"},"hover_event":{"action":"show_text","value":"Delete the nearest function"}},\
    {"text":"Delete Puzzle\n","color":"blue","click_event":{"action":"copy_to_clipboard","value":"/function whimc:barrelbot/dev/delete_puzzle"},"hover_event":{"action":"show_text","value":"Delete the linked puzzle"}},\
    {"text":"Contents\n","color":"blue","click_event":{"action":"change_page","page":1}}]}]}]
