extends ProgressBar

func _ready() -> void:
	value = 0 # make bar 0% filled at game start

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("increase_meter"):
		if value != 100:
			value += 25
	if Input.is_action_just_pressed("decrease_meter"):
		if value != 0:
			value -= 25
