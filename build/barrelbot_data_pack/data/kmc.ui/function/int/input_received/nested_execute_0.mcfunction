data remove storage kmc:io text_input
data modify storage kmc:io text_input set from entity @s SelectedItem.components."minecraft:writable_book_content".pages[0].raw
data modify storage kmc:io text_input set from entity @s SelectedItem.components."minecraft:written_book_content".pages[0].raw
data modify storage kmc:io text_input set from entity @s SelectedItem.components."minecraft:written_book_content".pages[0].raw.text
