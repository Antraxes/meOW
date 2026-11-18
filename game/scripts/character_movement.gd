extends CharacterBody2D

const grid_size: int = 10
const tile_size: int = 32

enum States {IDLE, WALKING}

func _ready() -> void: # runs once at startup
	
	# randomly generate position on board
	var x_pos: int = 16 + (tile_size * randi_range(1, grid_size - 1)) # grid size is minus one because we are calculating from first tile, there are only nine tiles left in either direction
	var y_pos: int = 16 + (tile_size * randi_range(1, grid_size - 1))
	var starting_pos: Vector2 = Vector2(x_pos, y_pos)
	position = starting_pos; # position is an inbuilt variable of type Vector2
	
	$AnimatedSprite2D.play("idle")
func _physics_process(delta: float) -> void: # loops code within at a fixed interval as game is running, default is 60fps
	player_key_press()

func player_key_press() -> void:
	# --------------TASKS------------------
	# Add bounds to prevent movement outside viewport
	# --------------TASKS------------------
	
	# changed Input.is_action_just_released to Input.is_action_just_pressed as it initially felt like there was input delay until the change
	# move_up, move_down, move_left, move_right keys are setup in Input Map in Project Settings
	
	# this works, but movement is abrupt and quick. Research how to use tweens to move smoothly from one tile to another, and also add the running animation when moving.
	if Input.is_action_just_pressed("move_up"):
		# change y pos (y decreases upward)
		if position.y - tile_size < 0: # bounding
			pass
		else: 
			position.y -= tile_size
	elif Input.is_action_just_pressed("move_down"):
		# change y pos (y increases downward)
		if position.y + tile_size > grid_size * tile_size:
			pass
		else:
			position.y += tile_size
	elif Input.is_action_just_pressed("move_left"):
		# change x pos (x decreases left)
		if position.x - tile_size < 0:
			pass
		else:
			position.x -= tile_size
	elif Input.is_action_just_pressed("move_right"):
		# change x pos (x increases right)
		if position.x + tile_size > grid_size * tile_size:
			pass
		else:
			position.x += tile_size
