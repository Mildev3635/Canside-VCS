#extends Relic2D
extends Node2D
@onready var anim = $Area2D/Sprite2D

const relic_name = "DoubleJump_relic"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anim.play("unpressed")

func _on_body_entered(body: Node2D, relic_name) -> void:
	if body.is_in_group("Player"):
		#DaveInventory.add_relic(relic_name)
		anim.play("pressed")
		queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
