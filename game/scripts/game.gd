extends Node2D

var grid_array: Array[Array] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	create_grid_container()
	spawn_cats()
	spawn_buildings()
	spawn_wells()
	print_grid()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func create_grid_container() -> void:
	# fill grid array with arrays initialised with null values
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
				line += ". "
			else:
				line += str(grid_array[y][x].get_name()) + " "
		print(line)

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

func spawn_buildings() -> void:
	const building_scene = preload("res://game/scenes/buildings/building.tscn")
	for i in range(10): 
		var building_instance: Area2D = building_scene.instantiate()
		HelperFunctions.randomly_spawn_scene(building_instance) # choose a rand pos for building
		var building_grid_pos: Vector2 = HelperFunctions.convert_pos_to_grid_cell(building_instance.position)
		grid_array[building_grid_pos.y][building_grid_pos.x] = building_instance
		add_child(building_instance)

func spawn_wells() -> void:
	const well_scene = preload("res://game/scenes/buildings/well.tscn")
	for i in range(1):
		var well_instance: Area2D = well_scene.instantiate()
		add_child(well_instance)
