@tool
class_name ProvinceMap2D extends Node2D

@export var province_map: ProvinceMap:
	set(value):
		if province_map and province_map.changed.is_connected(_on_province_map_changed):
			province_map.changed.disconnect(_on_province_map_changed)
		
		province_map = value
		
		if province_map:
			province_map.changed.connect(_on_province_map_changed)
		
		queue_redraw()

@export var fill_color: Color = Color(0.5, 0.7, 0.9, 0.7):
	set(value):
		fill_color = value
		queue_redraw()

@export var outline_color: Color = Color.BLACK:
	set(value):
		outline_color = value
		queue_redraw()

@export var outline_width: float = 2.0:
	set(value):
		outline_width = value
		queue_redraw()

@export var use_random_colors: bool = true:
	set(value):
		use_random_colors = value
		queue_redraw()

func _ready() -> void:
	if province_map and not province_map.changed.is_connected(_on_province_map_changed):
		province_map.changed.connect(_on_province_map_changed)

func _on_province_map_changed() -> void:
	queue_redraw()

func _draw() -> void:
	if not province_map or not province_map.map_shape:
		return
	
	for i in range(province_map.map_shape.size()):
		var polygon: PackedVector2Array = province_map.map_shape[i]
		
		if polygon.size() < 3:
			continue
		
		# Determine color
		var color: Color = fill_color
		if use_random_colors:
			var hue: float = fmod(i * 0.618033988749895, 1.0)
			color = Color.from_hsv(hue, 0.6, 0.9, 0.7)
		
		# Draw polygon
		draw_colored_polygon(polygon, color)
		draw_polyline(polygon, outline_color, outline_width, true)
