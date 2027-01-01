extends Node2D

var grid_array: Array[Array] = []
var blocked_cells: Dictionary = {} # used to prevent certain scenes from spawning in cells surrounding a well

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	create_grid_container()
	spawn_cats()
	spawn_wells() # keep this before spawn_buildings()
	spawn_buildings()
	print_grid()
	spawn_players()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func create_grid_container() -> void:
	# fill grid array with arrays initialised with null values
	# array of 5x5 looks like
	#[
		#[null, null, null, null, null],
		#[null, null, null, null, null],
		#[null, null, null, null, null],
		#[null, null, null, null, null],
		#[null, null, null, null, null],
	#]
	for y in range(GlobalConstants.GRID_SIZE):
		var row: Array = []
		for x in range(GlobalConstants.GRID_SIZE):
			row.append(null)
		grid_array.append(row)

func print_grid() -> void:
	for y in range(GlobalConstants.GRID_SIZE):
		var line: String = ""
		for x in range(GlobalConstants.GRID_SIZE):
			if grid_array[y][x] == null:
				line += "null "
			else:
				line += grid_array[y][x] + " "
		print(line)

func spawn_players() -> void:
	# add these back in when assigning of players to controllers works
	#const delivery_driver_scene: PackedScene = preload("res://game/scenes/characters/delivery_driver.tscn")
	const social_worker_scene: PackedScene = preload("res://game/scenes/characters/social_worker.tscn")
	#const scene_array: Array[PackedScene] = [delivery_driver_scene, social_worker_scene]
	#const scene_array: Array[PackedScene] = [delivery_driver_scene] # replace with above array later
	const scene_array: Array[PackedScene] = [social_worker_scene]
	for scene in scene_array:
		var scene_instance: CharacterBody2D = scene.instantiate()
		HelperFunctions.randomly_spawn_scene(scene_instance)
		add_child(scene_instance)

func spawn_cats() -> void:
	# load the cat_scene
	const cat_scene = preload("res://game/scenes/characters/cat.tscn")
	# range is not inclusive, meaning a value of 4 will create 4 cats as it goes 0, 1, 2, 3
	for i in range(3): 
		# use the cat scene to make multiple instances of the cat
		var cat_instance: CharacterBody2D = cat_scene.instantiate()
		# add each instance to the parent node which is game
		add_child(cat_instance)
		
		# used to debug when cats were spawning outside of viewport
		# bug was position of original cat scene not being at origin
		#print("Cat local position: ", cat_instance.position)
		#print("Cat global position: ", cat_instance.global_position)

# spawns buildings and adds them to grid_array
func spawn_buildings() -> void:
	const building_scene = preload("res://game/scenes/buildings/building.tscn")
	const social_worker_building_scene = preload("res://game/scenes/buildings/social_worker_building.tscn")
	add_to_grid_array_and_spawn(building_scene, 20)
	add_to_grid_array_and_spawn(social_worker_building_scene, 1)
	

func spawn_wells() -> void:
	const well_scene: PackedScene = preload("res://game/scenes/buildings/well.tscn")
	add_to_grid_array_and_spawn(well_scene, 1)

# i started to write the code so that well spawning also checks the grid_array for scenes.
# whilst doing this i realised the code was similar to the previous code in spawn_buildings
# and so i made this function to work for all scenes that would be added to the grid
# i also changed the while loop so that its more clean and concise, and is included in the code documentation
# DO NOT USE THIS FOR PLAYERS OR NPCS - this code is for static scenes that can be interacted with ONLY
func add_to_grid_array_and_spawn(preloaded_scene: PackedScene, num_of_instances: int) -> void:
	# loops for number of scenes wanted on map
	for i in range(num_of_instances):
		var scene_instance: Node2D = preloaded_scene.instantiate()
		var scene_grid_pos: Vector2
		var num_of_attempts: int = 0
		
		# this is used to help show speech bubble sprite when social worker activates buildings
		if scene_instance.name == "Building":
			scene_instance.add_to_group("Buildings")
			
		# loops until a free tile is found, stops if no free tile is found after checking them all
		# a free tile is a tile that has no buildings on it and also is not blocked
		# cells are considered blocked if they are neighbouring a well (all 8 tiles, not just cardinal)
		while num_of_attempts < GlobalConstants.GRID_SIZE * GlobalConstants.GRID_SIZE:
			HelperFunctions.randomly_spawn_scene(scene_instance)
			scene_grid_pos = HelperFunctions.convert_pos_to_grid_cell(scene_instance.position)
			# check to see if tile is empty AND is not in the dictionary of blocked cells
			if grid_array[scene_grid_pos.y][scene_grid_pos.x] == null and not blocked_cells.has(scene_grid_pos):
				if scene_instance.name == "Well":
					HelperFunctions.block_well_neighbours(scene_grid_pos, blocked_cells)
					# print("Well created and neighbours blocked") # used for debugging
				break
			num_of_attempts += 1
		# when free tile is found, add to the grid_array
		grid_array[scene_grid_pos.y][scene_grid_pos.x] = scene_instance.name
		add_child(scene_instance)
		
