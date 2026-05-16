extends CharacterBody2D
@export var sprite: AnimatedSprite2D
signal fnsd

var xpos: Vector2
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var attacking: bool = 0

func _physics_process(delta: float) -> void:
	#* Add the gravity.
	#if not is_on_floor():
		#velocity += get_gravity() * delta
#fin
	## Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		#velocity.y = JUMP_VELOCITY
	position.x = xpos.x
	## Get the input direction and handle the movement/deceleration.
	## As good practice, you should replace UI actions with custom gameplay actions.
	#var direction := Input.get_axis("ui_left", "ui_right")
	#if direction:
		#velocity.x = direction * SPEED
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)
#
	#move_and_slide()
	


func anims():
	if !attacking:
		sprite.play("idle")
		$AnimationPlayer.play("idle")
