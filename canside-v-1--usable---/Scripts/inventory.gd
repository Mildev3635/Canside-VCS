extends Node

var items = []
var max_slots = 24

func add_item(item_datagpt):
	if items.size() < max_slots:
		items.append(item_datagpt)
		return true
	return false

func remove_item(index):
	if index >= 0 and index < items.size():
		items.remove_at(index)

func get_item(index):
	if index >= 0 and index < items.size():
		return items[index]
	return null

#(CanvasLayer
#	└── Control
 #   	 ├── BackgroundPanel
#		 ├── Tabs
 #  	 	 │   ├── EquipmentButton
  # 	 	 │   ├── ItemsButton
  # 		 │   ├── RelicsButton
   #		 ├── GridContainer
   	#	 ├── DescriptionPanel
   	#	 │   ├── ItemName
   	#	 │   ├── Description
   	#	 │   └── Stats
   	#	 └── EquipPanel
   	#	     ├── WeaponSlot
   	#	     ├── ArmorSlot
   	#	     ├── RelicSlot
