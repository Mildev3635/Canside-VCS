extends Node
@onready var Inv = Inventory.new()
var Has
func _ready() -> void:
	Has = Inv.get_meta_list()
	print(Has)
