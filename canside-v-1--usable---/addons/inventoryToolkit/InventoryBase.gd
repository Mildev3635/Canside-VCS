extends Control
class_name InventoryBase

signal InventoryUpdate

@export var Items : Array[ItemStack] = [] 
@export var SlotCount : int = 8
@export var WeightLimit : int = 0
@export var SelectedItem : int = -1

func RefreshSlotSize():
	if SlotCount > len(Items):
		var index = len(Items) - 1 
		for item in range(len(Items), SlotCount):
			Items.append(ItemStack.new())
			
func AddItem(item : ItemBase) -> bool:
	for stack in Items:
		if stack.Quantity() == 0 or (stack.ItemTypeId == item.TypeId and stack.FreeStack() > 0):
			stack.AddItem(item)
			emit_signal("InventoryUpdate")
			return true
	return false

func UseItem(index : int) -> ItemBase:
	var result = null
	if len(Items) - 1 >= index and Items[index].Quantity() > 0:
		result = Items[index].GetItem()
		emit_signal("InventoryUpdate")
	return result

func UseSelectedItem() -> ItemBase:
	if SelectedItem > -1:
		return UseItem(SelectedItem)
	return null
