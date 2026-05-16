extends Area2D
var dead: bool
var xp_drop = 10

func _on_area_entered():
	dead = true
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	check_dead()
func check_dead():
	if dead:
		
		#queue_free()
		hide()
		
		
		#Dav3.xp += xp_drop
	if !dead:
		show()


func _on_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	dead = true # Replace with function body.


func _on_body_entered(body: Node2D) -> void:
	dead = true # Replace with function body.


#func _on_mouse_entered() -> void:
	#dead = true # Replace with function body.


func _on_button_pressed() -> void:
	!dead # Replace with function body.
