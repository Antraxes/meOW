extends TileMapLayer

func _ready() -> void:
	var tile_map_layer: TileMapLayer = self
	
	# this is for whenever i change the number of tiles to 20x20, comment out if 10x10
	# This makes the size of tiles 16x16px
	tile_map_layer.scale = Vector2(0.5, 0.5)
	
	#https://docs.godotengine.org/en/stable/classes/class_tilemaplayer.html
	# https://www.reddit.com/r/godot/comments/13k98b0/how_do_i_use_set_cell/
	# very helpful in learning how to place tiles using a tilemaplayer in code
	
	for x: int in GlobalConstants.GRID_SIZE:
		for y: int in GlobalConstants.GRID_SIZE:
			# important note for future me and nikki, 
			# set_cell() does not have a layer param, despite online sources,
			# it is deprecated according to official docs
			tile_map_layer.set_cell(Vector2i(x,y), 0, Vector2i(2,4))
