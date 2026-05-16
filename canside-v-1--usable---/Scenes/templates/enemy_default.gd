extends Node2D
class_name enemy2D
@onready var Player1 = Dave.new()
var key: Array 
var hp: int
var xp_dropped: int
var dead = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func check_death():
	if hp <= 0:
		dead = true
	elif hp > 0:
		dead = false
	if dead:
		Player1.xp += xp.dropped
		queue_free()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
