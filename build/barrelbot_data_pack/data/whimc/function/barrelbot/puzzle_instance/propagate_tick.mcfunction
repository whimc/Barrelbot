# Clear an in-progress queue saved by the old runtime on world upgrade.
scoreboard players set $propagate_active whimc.dummy 0
tag @a remove whimc.queue_initiator
