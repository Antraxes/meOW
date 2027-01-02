extends PlayerInteractionComponent
class_name SocialWorkerInteractionComponent

var activated_buildings: Array[Node] = []

func check_player_interaction() -> void:
	if Input.is_action_just_pressed("interact"):
		var root_game_node: Node2D = self.get_parent().get_parent()
		var grid_array: Array[Array] = root_game_node.get("grid_array")
		var player_grid_coords: Vector2 = HelperFunctions.convert_pos_to_grid_cell(self.get_parent().position)
		# print("Player grid coords are: " + str(player_grid_coords))
		
		# exit function early if social worker not on same tile as her building
		if grid_array[player_grid_coords.y][player_grid_coords.x] != "SocialWorkerBuilding":
			return
			
		# buildings are assigned group in add_to_grid_array_and_spawn() in game.gd
		var buildings: Array[Node] = get_tree().get_nodes_in_group("Buildings")
		var num_of_buildings: int = buildings.size()
		var counter: int = 0
		
		# loop until 3 houses activate or number of unactivated buildings is 0
		while counter < 3 and activated_buildings.size() < num_of_buildings:
			var building: Node = buildings.pick_random()
			if building not in activated_buildings:
				activated_buildings.append(building)
				counter += 1
				var speech_bubble_sprite: Sprite2D = building.get_node("SpeechBubbleSprite") 
				speech_bubble_sprite.show()
		if activated_buildings.size() == num_of_buildings:
			print("No more buildings can be activated")
