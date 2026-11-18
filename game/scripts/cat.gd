extends CharacterBody2D

const grid_size: int = 10
const tile_size: int = 32
var frame_counter: int = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# randomly generate position on board
	var x_pos: int = 16 + (tile_size * randi_range(1, grid_size - 1)) # grid size is minus one because we are calculating from first tile, there are only nine tiles left in either direction
	var y_pos: int = 16 + (tile_size * randi_range(1, grid_size - 1))
	var starting_pos: Vector2 = Vector2(x_pos, y_pos)
	position = starting_pos # position is an inbuilt variable of type Vector2
	$AnimatedSprite2D.play("idle")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _physics_process(delta: float) -> void:
	frame_counter += 1
	if frame_counter % 60 == 0:
		cat_movement()

func cat_movement() -> void:
	# --------------TASKS------------------
	# Add bounds to prevent movement outside viewport
	# --------------TASKS------------------
	frame_counter = 0
	# randomly choose an integer from 0, 1, 2, 3
	# maybe use randi_range if this doesn't work
	var random_num: int = randi() % 4
	# 0 is left, 1 is up, 2 is right, 3 is down
	match random_num:
		0:
			if position.x - tile_size < 0: # bounding
				pass
			else: 
				position.x -= tile_size
		1:
			if position.y - tile_size < 0:
				pass
			else:
				position.y -= tile_size
		2:
			if position.x + tile_size > grid_size * tile_size:
				pass
			else:
				position.x += tile_size
		3:
			if position.y + tile_size > grid_size * tile_size:
				pass
			else:
				position.y += tile_size
