extends Node
signal resume

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_save_pressed() -> void:
	save()
	
func  save():
	pass

func load_save():
	pass

func _on_load_pressed():
	load_save()

func _on_resume_pressed():
	get_parent().get_parent().pause_menu.hide()
	get_parent().get_parent().paused = false
	print("pause works")

func _on_quit_pressed():
	get_tree().quit()

func _on_save_and_exit_pressed() -> void:
	save()
	get_tree().quit()


func _on_settings_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Settings_menu.tscn")


func _on_inventory_pressed() -> void:
	pass # Replace with function body.


func _on_companions_pressed() -> void:
	pass # Replace with function body.


func _on_abilities_pressed() -> void:
	pass # Replace with function body.


func _on_missions_pressed() -> void:
	pass # Replace with function body.


func _on_map_pressed() -> void:
	pass # Replace with function body.
