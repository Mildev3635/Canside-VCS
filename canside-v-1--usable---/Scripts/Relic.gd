extends Node2D
class_name Relic2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _on_body_entered(body: Node2D, relic_name) -> void:
	if body.is_in_group("Player"):
		DaveInventory.add_relic(relic_name)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
