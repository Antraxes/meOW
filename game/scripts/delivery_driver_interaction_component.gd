extends PlayerInteractionComponent

class_name DeliveryDriverInteractionComponent

@onready var bottle_sprite: Sprite2D = $"../BottleSprite"
var is_holding_bottle: bool = false
	
func check_player_interaction() -> void:
	if Input.is_action_just_pressed("interact"):
		var root_game_node: Node2D = self.get_parent().get_parent()
		# get grid_array from Game node
		var grid_array: Array[Array] = root_game_node.get("grid_array")
		# get pixel coords of player and convert to grid coords
		var player_grid_coords: Vector2 = HelperFunctions.convert_pos_to_grid_cell(self.get_parent().position)
		# print("Player grid coords are: " + str(player_grid_coords))
		
		# check if player is on the same tile as a well
		if grid_array[player_grid_coords.y][player_grid_coords.x] == "Well":
			# look for empty tiles around the well
			var empty_neighbour_pos: Vector2 = HelperFunctions.check_neighbouring_grid_cells(grid_array, player_grid_coords)
			# print("Empty neighbour grid pos is: " + str(empty_neighbour_pos))
			# create a bottle instance
			const bottle_scene: PackedScene = preload("res://game/scenes/items/pack_of_bottles.tscn")
			var bottle_instance: Node2D = bottle_scene.instantiate()
			# print("Bottle starts at x: " + str(bottle_instance.global_position.x) + " y: " + str(bottle_instance.global_position.y))
			var half_a_tile: Vector2 = Vector2(GlobalConstants.TILE_SIZE / 2.0, GlobalConstants.TILE_SIZE / 2.0)
			# place bottle in the empty tile and reposition to the center of the tile
			bottle_instance.global_position = HelperFunctions.convert_grid_cell_to_pos(empty_neighbour_pos) + half_a_tile
			# add the bottle instance to the game
			root_game_node.add_child(bottle_instance)
			grid_array[empty_neighbour_pos.y][empty_neighbour_pos.x] = bottle_instance.name
			# print("Bottle created at x: " + str(bottle_instance.global_position.x) + " y: " + str(bottle_instance.global_position.y))
		
		elif grid_array[player_grid_coords.y][player_grid_coords.x] == "PackOfBottles":
			#print("You interacted with bottles")
			bottle_sprite.set_visible(true)
			is_holding_bottle = true
			# find pack of bottles, check if it exists, then remove it from game and also grid_array
			# if it does not exist, close game and print error using assert
			var pack_of_bottles: Variant = root_game_node.get_node_or_null("PackOfBottles")
			if pack_of_bottles == null:
				assert(false, "No PackOfBottles node found, check to see if it is a child of the Game node")
			# https://forum.godotengine.org/t/how-exactly-remove-child-works/2842
			pack_of_bottles.queue_free() # this is better than remove child as queue_free also removes the node from memory
			grid_array[player_grid_coords.y][player_grid_coords.x] = null
