extends TextureButton

var item_data: ItemData = null
signal slot_selected(item)

func set_item(data):
	item_data = data
	$Icon.texture = data.icon if data else null

func _pressed():
	slot_selected.emit(item_data)

func set_selected(active: bool):
	$SelectionFrame.visible = active
