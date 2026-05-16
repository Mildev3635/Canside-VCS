extends Node2D
class_name Portal_block
@export var transition_object: Portal_transition_object
@export var Sprite_texture: CompressedTexture2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_area_2d_body_entered(_body: Node2D) -> void:
	if get_tree().current_scene == transition_object.room1:
		get_tree().change_scene_to_packed(transition_object.room2)
	elif get_tree().current_scene == transition_object.room2:
		get_tree().change_scene_to_packed(transition_object.room1) # Replace with function body.
