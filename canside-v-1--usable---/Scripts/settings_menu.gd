extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn") # quit game 
	

func _on_contact_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/contact_menu.tscn")


func _on_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/credits_menu.tscn")
func _on_escape_pressed():
	if Input.is_action_pressed("esc"):
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
	elif Input.is_action_pressed("esc2"):
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
	elif Input.is_action_pressed("esc3"):
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
		
