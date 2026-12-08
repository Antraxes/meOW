extends Area2D

# found type for images fromm https://docs.godotengine.org/en/stable/classes/class_sprite2d.html#class-sprite2d-property-texture
# store A or B image in interactable_image
@export var interactable_image: Texture2D
@onready var button_sprite : Sprite2D = $ButtonPrompt

func _ready() -> void:
	button_sprite.texture = interactable_image
	button_sprite.visible = false
	
	HelperFunctions.randomly_spawn_scene(self)
	
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		button_sprite.visible = true
		print("Player detected!")

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		button_sprite.visible = false
