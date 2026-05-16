extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _input(event):
	if Input.is_action_pressed("ui_right"):
		position.x += 1
		 # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
