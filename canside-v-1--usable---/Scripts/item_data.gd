extends Resource
class_name ItemData

@export var item_name: String
@export var icon: Texture2D
@export_multiline var description: String

@export_enum("weapon", "armor", "consumable", "relic", "key")
var item_type: String

@export var attack: int = 0
@export var defense: int = 0
@export var magic: int = 0
@export var price: int = 0
