extends Node2D

# used to keep track of areas entered and exited by player. 
# This is to fix a bug where the button prompt doesnt work when player moves
# from one area2d to another. now button prompt only stops displaying when
# entered_areas is empty
@onready var a_button_sprite: Sprite2D = $"../AButtonSprite"
@onready var player_hitbox: Area2D = $"../Hitbox"
var entered_areas: Array[Area2D] = [] 

func _ready() -> void:
	# this is programatically connecting signals which is easier in my head for me to conceptualise compared to doing it in the inspector
	player_hitbox.area_entered.connect(_on_area_2d_area_entered)
	player_hitbox.area_exited.connect(_on_area_2d_area_exited)
	
func check_player_interaction() -> void:
	if Input.is_action_just_pressed("interact"):
		var overlapping_hitboxes: Array[Area2D] = player_hitbox.get_overlapping_areas()
		for hitbox in overlapping_hitboxes:
			if hitbox is Area2D and hitbox is Well: # Well is the class_name for Well scenes which is setup in Well script
				pass

# this didn't work for ages, figured out that in the inspector
# set collision layer on the area2d node itself, not the player node
# layer is what the object is, mask is what it can interact with
func _on_area_2d_area_entered(area: Area2D) -> void:
	#print("Area entered: " + area.get_name())
	# keep track of area2d's entered
	if area not in entered_areas: # use of "not in" was a syntax guess and it works! love gdscript actually
		entered_areas.append(area)
	a_button_sprite.set_visible(true)

func _on_area_2d_area_exited(area: Area2D) -> void:
	#print("Area entered: " + area.get_name())
	# remove area2d from array when player exits it
	if area in entered_areas:
		entered_areas.erase(area)
	# only hide button prompt if entered_areas in empty, meaning the player is not within any area2Ds
	if entered_areas.size() == 0:
		a_button_sprite.set_visible(false)
