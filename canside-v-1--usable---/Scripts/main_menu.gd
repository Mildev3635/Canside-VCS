extends Control
@export var main: PackedScene
@export var test: PackedScene
@export var settings: PackedScene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#preload("res://Scenes/main_scene.tscn")
	preload("res://Scenes/Settings_menu.tscn")
	preload("res://Scenes/test_room.tscn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
var tts = "Test-ies"

func _on_start_pressed() -> void:
	Steam.setAchievement("New Game!")
	print("Steam.setAchievement('New Game!')")
	get_tree().change_scene_to_file("res://Scenes/main_scene.tscn") #load main scene


func _on_settings_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Settings_menu.tscn") # test if working
func _on_test_room_pressed() -> String:
	get_tree().change_scene_to_file("res://Scenes/test_room.tscn")
	print(var_to_str(tts))
	return var_to_str(tts)

func _on_exit_pressed() -> void:
	get_tree().quit() # quit game 
func _on_escape_pressed():
	if Input.is_action_pressed("esc"):
		get_tree().change_scene_to_file("res://main_menu.tscn")
	elif Input.is_action_pressed("esc2"):
		get_tree().change_scene_to_file("res://main_menu.tscn")
	elif Input.is_action_pressed("esc3"):
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
		
