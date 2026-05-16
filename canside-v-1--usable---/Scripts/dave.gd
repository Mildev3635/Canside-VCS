extends CharacterBody2D
class_name Dav3

#signal finsd
#@export var froggy: AnimatedSprite2D
@onready var Pkeys = Pkeyhandler
@onready var AnPro = $"../Animspro"
@export var marker: CharacterBody2D;
#@onready var Portal1 = Portal.new()
@export var Louie: CharacterBody2D 
@export var M_louie = preload("res://Scenes/louie_markr.tscn")
#@export var Scene1 = preload("res://Scenes/main_scene.tscn")
#@export var Scene2 = preload("res://Scenes/in_body_draft.tscn")
@onready var load_proj = preload("res://Scenes/projectile.tscn")
@onready var anim = $dave_animated
@onready var sprite = $Sprite2D
@onready var froggy: AnimatedSprite2D = %froggy
@onready var pause_menu = $Camera2D/pause
@onready var stand_col = $Standing_col
@onready var roll_col = $Rolling_col
@onready var stats = stats_dave
@onready var cam = $CharacterBody2D/Camera2D
@onready var blasteraudio = blaster_audio.new()
@onready var proj_start_pos: Marker2D = $Marker2D
var cur_scn 
var next_scn

#constants
const JUMP_CUT = 0.5  # how much jump is reduced when released early
const SPEED = 300.0
const JUMP_VELOCITY = -600.0
const FRICTION = 100
#end of constants


#global variables
var mrkr_last_x
var debug = 1
var level = 0
var needed_xp = 25
var new_global = global.new()
var equipped: String

var hp = 100
var xp = 0
var defense = 1
var strength = 1
var portal_entered = false
#relics
var has_double_jump = false
var looking_left = false
#battle
var attack_damage = 0
var received_damage = 0
var critical = false
var bfrag1hit = 10
var cr1hit = 5
var is_attacking = false
#pause
var paused = false
#var cur_scn : String = "res://Scenes/main_menu.tscn"

var jump_count = 0
var is_wall_sliding :bool = false

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
#end of global variables
func _ready() -> void:
	#pause_menu.show()
	#add_child(froggy)
	marker.hide()
	#add_user_signal("resume")
func _physics_process(delta):
	cur_scn = get_tree().current_scene
	
	
	get_gravity_2(delta)
	
	double_jump()
	handle_jump()
	wall_slide(delta)
	movement()
	
	#animations()
	
	attack(delta)
	#Louie.fnsd.connect(louie_move_to_marker())
	move_and_slide()
#	update_stats()
	animations()
	get_paused()
	pause()
	handle_jump_count()
	wall_jump()
	if not is_on_floor():
		velocity.y += gravity * delta
	check_pass_through()
	call_scene()
#	print(DaveInventory.relics_inventory.has("DoubleJump_relic"))
#···················
#···················
#global functions
func update_camera():
	if !is_inside_tree():
		#cam
		pass
func get_paused():
	
	#if paused:
		#pause_menu.show()
	#else:
		#pause_menu.hide()
	pass
		
func update_stats():
	
	xp = stats.xp
	hp = stats.hp
	defense = stats.defense
	strength = stats.strength
	return "updated"

func call_scene():
	var _Portal2 = Portal.new()
	#if cur_scn == Scene1:
	#	print("S1")
	#	next_scn = Scene2
	#if portal_entered:
	#	get_tree().change_scene_to_file(next_scn)
func pause():
	if Input.is_action_just_pressed("pause"):
		if paused:
			pause_menu.hide()
			#pause_menu.queue_free()
			paused = 0
			Engine.time_scale = 1
			print("unpause")
		else:
			pause_menu.show()
			paused = 1
			Engine.time_scale = 0
			print("pause")
		#paused = !paused
func change():
	get_tree().change_scene_to_file("res://Scenes/in_body_draft.tscn")
func _input(event):
#	if event.is_action_pressed("up_arrow"):
#		Engine.time_scale += 0.5
	#if event.is_action_pressed("ui_down"):
#		Engine.time_scale -= 0.5
	if event.is_action_pressed("engine_normal"):
		Engine.time_scale = 1
		
	if Input.is_action_just_pressed("L"):
		marker.xpos = position.x
		if marker.is_visible_in_tree():
			marker.hide()
		elif !marker.is_visible_in_tree():
			marker.show()
		



func get_gravity_2(_delta):
	#if not is_on_floor():
	#	velocity.y += gravity * delta
	pass
func _on_escape_pressed():
	if Input.is_action_pressed("esc"):
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
	elif Input.is_action_pressed("esc2"):
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
	elif Input.is_action_pressed("esc3"):
		get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
func level_up():
	if xp >= needed_xp:
		level += 1
		needed_xp = (1.5 * needed_xp) + needed_xp
func update_level_stats():
	if level == 0:   
		strength = 1
	elif level >=1 and level <= 7:
		strength = level * 2
	elif level == 8:
		strength = 15
	elif level >=9 and level <= 11:
		strength = 16
	elif level >=12 and level <= 14:
		strength = 17
	elif level >=15 and level <= 17:
		strength = 18
	elif level == 18:
		strength = 19
	elif level > 19:
		strength = 22
	
#end of global functions

#····················
#····················

#attack functions

func attack(delta):
	if Input.is_action_pressed("attack"):
		is_attacking = true
		
		equipped = "bfrag1"
		debug = 0
		if equipped == "bfrag1":
			attack_with_bone(delta)
			attack_damage = 3
			

		elif debug == 1:
			shoot_chemo_ray(delta)
			attack_damage = 2
		
		
func two_sec_timer():
	is_attacking = true
	if Input.is_action_just_pressed("attack"):
		await get_tree().create_timer(1.5).timeout
		is_attacking = false
	
func attack_with_bone(_delta):
	#attack_damage = /bonehit/ * (strength * 0.5)
	AnPro.play("bone")
	froggy.play("bone_attack_dave")
	two_sec_timer()
	await get_tree().create_timer(1).timeout
	#if froggy.animation_finished:
	#	froggy.play("idle_dave")
	#	AnPro.play("idle")
	

func shoot_chemo_ray(_delta):
	#if critical:
		#attack_damage = /cr1hit/ * 2
	#else:
		#attack_damage = /cr1hit/
	#blasteraudio.p()
	
	var new_load_proj = load_proj.instantiate()
	add_child(new_load_proj)
	get_child(new_load_proj).show()
	new_load_proj.position = proj_start_pos.global_position
	new_load_proj.fire()
	


#ennd attack functions


#movement functions
func handle_jump_count():
	if is_on_floor():
		jump_count = 0
		
func pure_jump():
	velocity.y = JUMP_VELOCITY
	jump_count += 1

func jump():
	pure_jump()

	if Input.is_action_just_released("ui_accept") and velocity.y < 0:
		velocity.y *= JUMP_CUT

		
func animations():
	if velocity.x == 0 and velocity.y == 0 and !is_attacking:
		#froggy.play("idle_dave")
		#AnPro.play("idle")
		#AnPro.animation_get_next("idle")
		#froggy.play("idle_dave")
		froggy.play("idle_dave")
		AnPro.play("idle")
		#await get_tree().create_timer(10).timeout
		
	elif velocity.y == 0 and !is_attacking:
		froggy.play("run")
	elif velocity.y > 0 and !is_wall_sliding and !is_attacking:
		froggy.play("fall")
	elif velocity.y < 0 and jump_count == 0 and !is_attacking:
		froggy.play("jump")
	elif !is_on_floor() and jump_count > 0 and !is_wall_sliding and !is_attacking:
		froggy.play("double_jump")
	elif is_wall_sliding and !is_attacking:
		froggy.play("wall_slide")
	froggy.flip_h = looking_left
	if looking_left:
		$Bone/bone_collision.position.x = -75
	if !looking_left:
		$Bone/bone_collision.position.x = 81

func movement():
	var direction = Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	if direction < 0:
		#sprite.flip_h = true
		looking_left = true
	elif direction > 0:
		#sprite.flip_h = false
		looking_left = false
	
	
func handle_jump():
	if Input.is_action_just_pressed("ui_accept") and !is_on_floor() and is_wall_sliding:
		jump()
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		jump()
func wall_jump():
	if Input.is_action_just_pressed("ui_accept") and is_wall_sliding:
		velocity.y = JUMP_VELOCITY
		velocity.x = SPEED
		froggy.play("double_jump")

func double_jump():
	if Input.is_action_just_pressed("ui_accept") and !is_on_floor() and jump_count < 2:
		pure_jump()

func wall_slide(_delta):
	if is_on_wall() and !is_on_floor():
		if Input.is_action_pressed("ui_left") or Input.is_action_pressed("ui_right"):
			is_wall_sliding = true
		else:
			is_wall_sliding = false
	else:
		is_wall_sliding = false
	if is_wall_sliding:
		velocity.y = min(velocity.y, FRICTION)
		jump_count = 0
func check_pass_through():
	if Input.is_action_pressed("ui_down"):
		set_collision_mask_value(9, false)
	else:
		set_collision_mask_value(9, true)
		
		

func louie_move_to_marker():
	Louie.xpos = mrkr_last_x
	Louie.move_and_slide()
#end of movement functions
#··················
#··················
func update_count():
	$Label2.text = var_to_str(jump_count)
