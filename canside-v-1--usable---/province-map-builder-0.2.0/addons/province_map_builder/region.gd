@tool
class_name Region extends Resource


@export var name: String = "":
	set(value):
		name = value
		changed.emit()

@export var color: Color = Color.WHITE:
	set(value):
		color = value
		changed.emit()

@export var cell_indices: Array[int] = []:
	set(value):
		cell_indices = value
		changed.emit()
