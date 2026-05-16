@tool
@icon("province_map_icon.svg")
class_name ProvinceMap extends Resource


@export var size: Vector2:
	set(value):
		size = value
		changed.emit()

@export var map_shape: Array[PackedVector2Array]:
	set(value):
		map_shape = value
		changed.emit()

@export var points: Array[Vector2]:
	set(value):
		points = value
		changed.emit()

@export var delauny_triangles: Array:
	set(value):
		delauny_triangles = value
		changed.emit()

@export var voronoi_polygons: Dictionary:  # point_index -> Array of Vector2 (circumcenters) [DEPRECATED]
	set(value):
		voronoi_polygons = value
		changed.emit()

@export var cells: Array[Array]:  # Array of polygons (each polygon is Array[Vector2])
	set(value):
		cells = value
		changed.emit()

@export var regions: Array[Region]

