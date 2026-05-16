extends Control

@onready var grid = $GridContainer
@onready var item_name = $DescriptionPanel/ItemName
@onready var description = $DescriptionPanel/Description
@onready var stats = $DescriptionPanel/Stats

@export var slot_scene: PackedScene
@export var inventory: Node

var selected_index = 0
var slots = []

func _ready():
	refresh()
	update_selection()

func refresh():
	slots.clear()

	for child in grid.get_children():
		child.queue_free()

	for i in range(inventory.max_slots):
		var slot = slot_scene.instantiate()
		grid.add_child(slot)
		slots.append(slot)

		if i < inventory.items.size():
			slot.set_item(inventory.items[i])

		slot.slot_selected.connect(show_item_info)

func show_item_info(item):
	if item == null:
		item_name.text = ""
		description.text = ""
		stats.text = ""
		return

	item_name.text = item.item_name
	description.text = item.description
	stats.text = "ATK: %d DEF: %d" % [item.attack, item.defense]

func update_selection():
	for i in range(slots.size()):
		slots[i].set_selected(i == selected_index)

	show_item_info(inventory.get_item(selected_index))
