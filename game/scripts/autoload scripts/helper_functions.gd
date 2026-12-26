extends Node
func randomly_spawn_scene(item: Node2D) -> void:
	# randomly generate position on board
	var x_pos: float = (GlobalConstants.TILE_SIZE / 2) + (GlobalConstants.TILE_SIZE * randi_range(1, GlobalConstants.GRID_SIZE - 1)) # grid size is minus one because we are calculating from first tile, there are only nine tiles (or 19) left in either direction
	var y_pos: float = (GlobalConstants.TILE_SIZE / 2) + (GlobalConstants.TILE_SIZE * randi_range(1, GlobalConstants.GRID_SIZE - 1))
	var starting_pos: Vector2 = Vector2(x_pos, y_pos)
	item.position = starting_pos; # position is an inbuilt variable of type Vector2

# finds the tile a specific pixel coord is in
func convert_pos_to_grid_cell(pixel_pos: Vector2) -> Vector2:
	# floor is used to round down
	var cell_x: int = int(floor(pixel_pos.x / GlobalConstants.TILE_SIZE))
	var cell_y: int = int(floor(pixel_pos.y / GlobalConstants.TILE_SIZE))
	return Vector2(cell_x, cell_y)
