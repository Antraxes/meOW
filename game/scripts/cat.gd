extends CharacterBody2D

const grid_size: int = 10
const tile_size: int = 32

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
