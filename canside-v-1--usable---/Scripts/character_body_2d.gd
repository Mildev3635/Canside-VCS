extends CharacterBody2D
@onready var sprite = $Sprite2D

const JUMP_CUT = 0.5  # how much jump is reduced when released early
const SPEED = 300.0
const JUMP_VELOCITY = -600.0
var jump_count = 0
func _input(event):
	if event.is_action_pressed("up_arrow"):
		print("A ver haz tu esto")
		
func _on_escape_pressed():
	if Input.is_action_pressed("esc"):
		get_tree().change_scene_to_file("res://main_menu.tscn")
	if Input.is_action_pressed("esc2"):
		get_tree().change_scene_to_file("res://main_menu.tscn")

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravity * delta
	
	
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_count += 1
	if Input.is_action_just_released("ui_accept") and velocity.y < 0:
		velocity.y *= JUMP_CUT
	if Input.is_action_just_pressed("ui_accept") and !is_on_floor() and jump_count < 1:
		velocity.y = JUMP_VELOCITY
		jump_count += 1
	if is_on_floor():
		jump_count = 0
	

	var direction = Input.get_axis("ui_left", "ui_right")


	if direction:
		velocity.x = direction * SPEED
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	if direction < 0:
		sprite.flip_h = true
		
	elif direction > 0:
		sprite.flip_h = false
	move_and_slide()
func update_count():
	$Label2.text = var_to_str(jump_count)
