extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_cats()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func spawn_cats() -> void:
	# load the cat_scene
	const cat_scene = preload("res://game/scenes/cat.tscn")
	# range is not inclusive, meaning a value of 4 will create 4 cats as it goes 0, 1, 2, 3
	for i in range(4): 
		# use the cat scene to make multiple instances of the cat
		var cat_instance: CharacterBody2D = cat_scene.instantiate()
		# add each instance to the parent node which is game
		add_child(cat_instance)
		print("Cat local position: ", cat_instance.position)
		print("Cat global position: ", cat_instance.global_position)
