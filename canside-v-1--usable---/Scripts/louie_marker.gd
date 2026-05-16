extends CharacterBody2D

signal finished

const XMOVE = 250

var xpos: int


func _ready() -> void:
	
	
	show()
	
	get_parent().Louie.emit_signal("fnsd")

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_left"):
		xpos -= XMOVE
	elif Input.is_action_just_pressed("ui_right"):
		xpos +=XMOVE
		
	elif Input.is_action_just_pressed("ui_accept"):
		get_parent().mrkr_last_x = xpos
		emit_signal("finished")
		hide()
	elif Input.is_action_just_pressed("L"):
		hide()


func _physics_process(_delta: float) -> void:
	# Add the gravity.
	position.x = xpos
