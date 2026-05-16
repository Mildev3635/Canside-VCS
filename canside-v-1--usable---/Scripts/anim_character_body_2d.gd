extends CharacterBody2D
@onready var sprite = $Sprite2D
@onready var froggy = $froggy

#constants
const JUMP_CUT = 0.5  # how much jump is reduced when released early
const SPEED = 300.0
const JUMP_VELOCITY = -600.0
const FRICTION = 100
#end of constants

#global variables
var jump_count = 0
var is_wall_sliding :bool = false
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
#end of global variables

func _physics_process(delta):
	get_gravity_2(delta)
	handle_jump()
	double_jump()
	wall_slide(delta)
	movement()
	animations()
	move_and_slide()
#···················
#···················
#global functions
func change():
	get_tree().change_scene_to_file("res://Scenes/in_body_draft.tscn")
func _input(event):
	if event.is_action_pressed("up_arrow"):
		print("A ver haz tu esto")
func get_gravity_2(delta):
	if not is_on_floor():
		velocity.y += gravity * delta
func _on_escape_pressed():
	if Input.is_action_pressed("esc"):
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
	elif Input.is_action_pressed("esc2"):
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
	elif Input.is_action_pressed("esc3"):
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
#end of global functions

#····················
#····················

#movement functions
func animations():
	#if velocity.x == 0 and velocity.y == 0:
		#froggy.play("idle")
	#elif velocity.y == 0:
		#froggy.play("run")
	#elif velocity.y > 0 and !is_wall_sliding:
		#froggy.play("fall")
	#elif velocity.y < 0 and jump_count == 0:
		#froggy.play("jump")
	#elif !is_on_floor() and jump_count > 0 and !is_wall_sliding:
		#froggy.play("double_jump")
	#elif is_wall_sliding:
		#froggy.play("wall_slide")
	pass
	#froggy.flip_h = velocity.x < 0
func movement():
	var direction = Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	if direction < 0:
		#sprite.flip_h = true
		pass
	elif direction > 0:
		#sprite.flip_h = false
		pass
func handle_jump():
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

func double_jump():
	if Input.is_action_just_pressed("ui_accept") and !is_on_floor() and jump_count < 1:
		velocity.y = JUMP_VELOCITY
		jump_count += 1

func wall_slide(delta):
	if is_on_wall() and !is_on_floor():
		if Input.is_action_pressed("ui_left") or Input.is_action_pressed("ui_right"):
			is_wall_sliding = true
		else:
			is_wall_sliding = false
	else:
		is_wall_sliding = false
	if is_wall_sliding:
		velocity.y = min(velocity.y, FRICTION)
#end of movement functions
#··················
#··················
func update_count():
	$Label2.text = var_to_str(jump_count)
