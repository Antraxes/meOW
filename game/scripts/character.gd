extends CharacterBody2D

#----------TODO-----------#
# figure out how to differentiate between different players and assign them classes
# could be based on enums and set a different enum value for each instatiated player?
# make sure to remove player from loading scene and instead instatiate it like cats
#-------------------------#
@onready var a_button_sprite: Sprite2D = $AButtonSprite
var is_moving: bool = false # to prevent multiple button presses whilst player is moving in tween
var tween_time: float = 0.35

func _ready() -> void: # runs once at startup
	HelperFunctions.randomly_spawn_scene(self)
	$AnimatedSprite2D.play("idle")
func _physics_process(_delta: float) -> void: # loops code within at a fixed interval as game is running, default is 60fps
	player_key_press()

func player_key_press() -> void:
	
	# changed Input.is_action_just_released to Input.is_action_just_pressed as it initially felt like there was input delay until the change
	# move_up, move_down, move_left, move_right keys are setup in Input Map in Project Settings
	
	# this works, but movement is abrupt and quick. Research how to use tweens to move smoothly from one tile to another, and also add the running animation when moving.
	# NOW FIXED WITH TWEENS
	
	if is_moving: # prevents code from running whilst tween is animating
		return
	
	if Input.is_action_just_pressed("move_up"):
		# change y pos (y decreases upward)
		if position.y - GlobalConstants.TILE_SIZE < 0: # bounding
			return
		else:
			# make sure to only create a tween when the action is pressed, otherwise many tweens will be made in the scene tree every frame
			# once tween_callback is called tween cleans itself up
			var tween: Tween = create_tween()
			var target_pos: float = position.y - GlobalConstants.TILE_SIZE
			is_moving = true
			$AnimatedSprite2D.play("move_up")
			tween.tween_property(self, "position:y", target_pos, tween_time)
			# func() without a name is a lambda in godot
			# tween callback runs after tween is finished
			tween.tween_callback(func() -> void:
				$AnimatedSprite2D.play("idle")
				is_moving = false
				
			)
	elif Input.is_action_just_pressed("move_down"):
		# change y pos (y increases downward)
		if position.y + GlobalConstants.TILE_SIZE > GlobalConstants.GRID_SIZE * GlobalConstants.TILE_SIZE:
			return
		else:
			var tween: Tween = create_tween()
			var target_pos: float = position.y + GlobalConstants.TILE_SIZE
			is_moving = true
			$AnimatedSprite2D.play("move_down")
			tween.tween_property(self, "position:y", target_pos, tween_time)
			tween.tween_callback(func() -> void:
				$AnimatedSprite2D.play("idle")
				is_moving = false
			)
	elif Input.is_action_just_pressed("move_left"):
		# change x pos (x decreases left)
		if position.x - GlobalConstants.TILE_SIZE < 0:
			return
		else:
			var tween: Tween = create_tween()
			var target_pos: float = position.x - GlobalConstants.TILE_SIZE
			is_moving = true
			$AnimatedSprite2D.play("move_left")
			tween.tween_property(self, "position:x", target_pos, tween_time)
			tween.tween_callback(func() -> void:
				$AnimatedSprite2D.play("idle")
				is_moving = false
			)
	elif Input.is_action_just_pressed("move_right"):
		# change x pos (x increases right)
		if position.x + GlobalConstants.TILE_SIZE > GlobalConstants.GRID_SIZE * GlobalConstants.TILE_SIZE:
			return
		else:
			var tween: Tween = create_tween()
			var target_pos: float = position.x + GlobalConstants.TILE_SIZE
			is_moving = true
			$AnimatedSprite2D.play("move_right")
			tween.tween_property(self, "position:x", target_pos, tween_time)
			tween.tween_callback(func() -> void:
				$AnimatedSprite2D.play("idle")
				is_moving = false
			)
	if Input.is_action_just_pressed("interact"):
		var overlapping_hitboxes: Array[Area2D] = $Hitbox.get_overlapping_areas()
		for hitbox in overlapping_hitboxes:
			if hitbox is Area2D and hitbox is Well: # Well is the class_name for Well scenes which is setup in Well script
				pass


# this didn't work for ages, figured out that in the inspector
# set collision layer on the area2d node itself, not the player node
# layer is what the object is, mask is what it can interact with
func _on_area_2d_area_entered(area: Area2D) -> void:
	#print("Area entered: " + area.get_name())
	a_button_sprite.set_visible(true)

func _on_area_2d_area_exited(area: Area2D) -> void:
	#print("Area entered: " + area.get_name())
	a_button_sprite.set_visible(false)
