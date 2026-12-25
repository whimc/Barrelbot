data modify storage whimc:legacy result[-1].components."minecraft:custom_model_data" set value {floats:[0.0f]}
execute store result storage whimc:legacy result[-1].components."minecraft:custom_model_data".floats[0] float 1 run data get storage whimc:legacy scratch.components."minecraft:custom_model_data"
