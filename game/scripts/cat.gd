extends CharacterBody2D

var frame_counter: int = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# randomly generate position on board
	var x_pos: int = 16 + (GlobalConstants.TILE_SIZE * randi_range(1, GlobalConstants.GRID_SIZE - 1)) # grid size is minus one because we are calculating from first tile, there are only nine tiles left in either direction
	var y_pos: int = 16 + (GlobalConstants.TILE_SIZE * randi_range(1, GlobalConstants.GRID_SIZE - 1))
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
			if position.x - GlobalConstants.TILE_SIZE < 0: # bounding
				pass
			else: 
				position.x -= GlobalConstants.TILE_SIZE
		1:
			if position.y - GlobalConstants.TILE_SIZE < 0:
				pass
			else:
				position.y -= GlobalConstants.TILE_SIZE
		2:
			if position.x + GlobalConstants.TILE_SIZE > GlobalConstants.GRID_SIZE * GlobalConstants.TILE_SIZE:
				pass
			else:
				position.x += GlobalConstants.TILE_SIZE
		3:
			if position.y + GlobalConstants.TILE_SIZE > GlobalConstants.GRID_SIZE * GlobalConstants.TILE_SIZE:
				pass
			else:
				position.y += GlobalConstants.TILE_SIZE
