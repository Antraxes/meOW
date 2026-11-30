class_name interactable
extends Area2D

enum InteractableType { WATER_BOTTLE, PHARMACY, CAT }

# export makes it so that there is a dropdown for what type of interactable 
# the item is, which is useful when coding a player colliding with it
@export var interactable_type : InteractableType = InteractableType.WATER_BOTTLE
	# randomly generate position on board
func _ready() -> void:
	HelperFunctions.randomly_spawn_scene(self)
