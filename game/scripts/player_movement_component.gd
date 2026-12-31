extends Node2D
class_name PlayerMovementComponent

@onready var player_sprite: AnimatedSprite2D = $"../AnimatedSprite2D"
var is_moving: bool = false # to prevent multiple button presses whilst player is moving in tween
var tween_time: float = 0.35


func _physics_process(_delta: float) -> void: # loops code within at a fixed interval as game is running, default is 60fps
	player_movement_key_press()

func player_movement_key_press() -> void:
	
	# changed Input.is_action_just_released to Input.is_action_just_pressed as it initially felt like there was input delay until the change
	# move_up, move_down, move_left, move_right keys are setup in Input Map in Project Settings
	
	# this works, but movement is abrupt and quick. Research how to use tweens to move smoothly from one tile to another, and also add the running animation when moving.
	# NOW FIXED WITH TWEENS
	
	# this code used to be attached to the player script, but ive since moved it to a new node called movementcomponent.
	# references to self has been changed to $".." as self no longer refers to the root player node.
	if is_moving: # prevents code from running whilst tween is animating
		return
	
	if Input.is_action_just_pressed("move_up"):
		# change y pos (y decreases upward)
		if $"..".position.y - GlobalConstants.TILE_SIZE < 0: # bounding
			return
		else:
			# make sure to only create a tween when the action is pressed, otherwise many tweens will be made in the scene tree every frame
			# once tween_callback is called tween cleans itself up
			var tween: Tween = create_tween()
			var target_pos: float = $"..".position.y - GlobalConstants.TILE_SIZE
			is_moving = true
			player_sprite.play("move_up")
			# $".." is a reference to the player node (the characterbody2D)
			tween.tween_property($"..", "position:y", target_pos, tween_time)
			# func() without a name is a lambda in godot
			# tween callback runs after tween is finished
			tween.tween_callback(func() -> void:
				player_sprite.play("idle")
				is_moving = false
				
			)
	elif Input.is_action_just_pressed("move_down"):
		# change y pos (y increases downward)
		if $"..".position.y + GlobalConstants.TILE_SIZE > GlobalConstants.GRID_SIZE * GlobalConstants.TILE_SIZE:
			return
		else:
			var tween: Tween = create_tween()
			var target_pos: float = $"..".position.y + GlobalConstants.TILE_SIZE
			is_moving = true
			player_sprite.play("move_down")
			tween.tween_property($"..", "position:y", target_pos, tween_time)
			tween.tween_callback(func() -> void:
				player_sprite.play("idle")
				is_moving = false
			)
	elif Input.is_action_just_pressed("move_left"):
		# change x pos (x decreases left)
		if $"..".position.x - GlobalConstants.TILE_SIZE < 0:
			return
		else:
			var tween: Tween = create_tween()
			var target_pos: float = $"..".position.x - GlobalConstants.TILE_SIZE
			is_moving = true
			player_sprite.play("move_left")
			tween.tween_property($"..", "position:x", target_pos, tween_time)
			tween.tween_callback(func() -> void:
				player_sprite.play("idle")
				is_moving = false
			)
	elif Input.is_action_just_pressed("move_right"):
		# change x pos (x increases right)
		if $"..".position.x + GlobalConstants.TILE_SIZE > GlobalConstants.GRID_SIZE * GlobalConstants.TILE_SIZE:
			return
		else:
			var tween: Tween = create_tween()
			var target_pos: float = $"..".position.x + GlobalConstants.TILE_SIZE
			is_moving = true
			player_sprite.play("move_right")
			tween.tween_property($"..", "position:x", target_pos, tween_time)
			tween.tween_callback(func() -> void:
				player_sprite.play("idle")
				is_moving = false
			)
	# only used for testing
	elif Input.is_action_just_pressed("click"):
		var mouse_pos: Vector2 = get_viewport().get_mouse_position()
		var tile_pos: Vector2 = HelperFunctions.convert_pos_to_grid_cell(mouse_pos)
		tile_pos = HelperFunctions.convert_grid_cell_to_pos(tile_pos) # this sets tile_pos to the origin of the tile (the top left)
		$"..".position = tile_pos + GlobalConstants.HALF_TILE
