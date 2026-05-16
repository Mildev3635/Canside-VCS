extends CanvasLayer

var is_open = false

func _input(event):
	if event.is_action_pressed("inventory"):
		is_open = !is_open
		visible = is_open
		get_tree().paused = is_open
