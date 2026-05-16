extends Node2D
#@onready var start_pos = get_parent().CharacterBody2D/Marker2D
var collided = false
var fired = false
var time_shot: float = 0
var damaged_enemy: Node2D
var cr1_dmg = 2
var proj_movement: Vector2 = Vector2()
var proj_dir = 1
var proj_speed = 10



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#position = get_parent().start_pos.global_position

func _physics_process(delta: float) -> void:
	if fired:
		show()
		time_shot += 1
		proj_movement.x = proj_dir * delta * proj_speed
		translate(proj_movement.normalized() * proj_speed)
	
	if fired == false:
		time_shot = 0
	
	if time_shot >= 100:
		pass
		#fired = false
		#hide()
		#get_start_pos()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func fire():
	#get_start_pos()
	show()
	#velocity.x = 50 #change to fit requirements
	fired = true

#func get_start_pos():
#	pass
	#	position.x = get_parent().start_pos.position.x
	#	position.y = get_parent().start_pos.position.y
	
#func _on_body_entered(body: Node2D) -> void:
#	if body_
#		collided = true
		
#		damaged_enemy = body
#		damaged_enemy.hp -= cr1_dmg
#		fired = false
	#hide()
#	get_start_pos()
