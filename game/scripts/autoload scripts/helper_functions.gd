extends Node
func randomly_spawn_scene(item: Node2D) -> void:
	# randomly generate position on board
	var x_pos: float = (GlobalConstants.TILE_SIZE / 2.0) + (GlobalConstants.TILE_SIZE * randi_range(0, GlobalConstants.GRID_SIZE - 1))
	var y_pos: float = (GlobalConstants.TILE_SIZE / 2.0) + (GlobalConstants.TILE_SIZE * randi_range(0, GlobalConstants.GRID_SIZE - 1))
	var starting_pos: Vector2 = Vector2(x_pos, y_pos)
	item.position = starting_pos; # position is an inbuilt variable of type Vector2

# finds the tile a specific pixel coord is in
func convert_pos_to_grid_cell(pixel_pos: Vector2) -> Vector2:
	# floor is used to round down
	var cell_x: int = int(floor(pixel_pos.x / GlobalConstants.TILE_SIZE))
	var cell_y: int = int(floor(pixel_pos.y / GlobalConstants.TILE_SIZE))
	return Vector2(cell_x, cell_y)

func convert_grid_cell_to_pos(grid_cell: Vector2) -> Vector2:
	var pixel_x: float = grid_cell.x * GlobalConstants.TILE_SIZE
	var pixel_y: float = grid_cell.y * GlobalConstants.TILE_SIZE
	return Vector2(pixel_x, pixel_y)

func check_neighbouring_grid_cells(grid_array: Array[Array], center_cell_pos: Vector2) -> Vector2:
	for dy: int in [-1, 0, 1]:
		for dx: int in [-1, 0, 1]:
			var new_x : float = center_cell_pos.x + dx
			var new_y : float = center_cell_pos.y + dy
			# check that surrounding tiles are not out of bounds
			if (new_y >= 0 and new_y <= GlobalConstants.GRID_SIZE - 1) and (new_x >= 0 and new_x <= GlobalConstants.GRID_SIZE - 1):
				if grid_array[new_y][new_x] == null:
					return Vector2(new_x, new_y)
	assert(false, "no empty neighbouring tiles found")
	
	# the below code is redundant bc of assert but ive put it there to satisfy static typing errors
	return Vector2(-1, -1)

func block_well_neighbours(well_cell: Vector2, blocked_cells_dict: Dictionary) -> void:
	for dy: int in [-1, 0, 1]:
		for dx: int in [-1, 0, 1]:
			var new_x : float = well_cell.x + dx
			var new_y : float = well_cell.y + dy
			# check that surrounding tiles are not out of bounds
			if (new_y >= 0 and new_y <= GlobalConstants.GRID_SIZE - 1) and (new_x >= 0 and new_x <= GlobalConstants.GRID_SIZE - 1):
				blocked_cells_dict[Vector2(new_x, new_y)] = true
