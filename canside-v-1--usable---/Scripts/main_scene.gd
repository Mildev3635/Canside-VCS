extends Node2D

#@onready var Portal1 = Portal.new()
#@onready var next_scene = preload("res://Scenes/in_body_draft.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	_on_escape_pressed()

func change():
	if Portal1.entered:
		pass
	#	get_tree().change_scene_to_file(next_scene)
func _on_escape_pressed():
	if Input.is_action_pressed("esc"):
		get_tree().change_scene_to_file("res://main_menu.tscn")
	elif Input.is_action_pressed("esc2"):
		get_tree().change_scene_to_file("res://main_menu.tscn")
	elif Input.is_action_pressed("esc3"):
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
		
