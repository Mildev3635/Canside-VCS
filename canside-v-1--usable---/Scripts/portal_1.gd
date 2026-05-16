extends Area2D
class_name Portal
#@onready var Plyr 
var entered = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
@warning_ignore("unused_parameter")
func _physics_process(delta):
	if entered:
		entered = true



@warning_ignore("unused_parameter")
func _on_body_entered(body: Node2D):
	#if body.is_in_group("Player"):
	entered = true
#	Plyr.portal_entered = entered
	return entered
	
	
func _on_escape_pressed():
	if Input.is_action_pressed("esc"):
		get_tree().change_scene_to_file("res://main_menu.tscn")
	elif Input.is_action_pressed("esc2"):
		get_tree().change_scene_to_file("res://main_menu.tscn")
	elif Input.is_action_pressed("esc3"):
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
		
