@tool
extends Control
class_name ProvinceMapDisplay

enum RenderMode {
	ALL_CELLS,
	REGIONS_ONLY,
	REGIONS_WITH_CELLS,
}

@export var province_map: ProvinceMap:
	set(value):
		if province_map and province_map.changed.is_connected(_on_province_map_changed):
			province_map.changed.disconnect(_on_province_map_changed)
		province_map = value
		if province_map:
			province_map.changed.connect(_on_province_map_changed)
		queue_redraw()

var render_mode: RenderMode = RenderMode.ALL_CELLS:
	set(value):
		render_mode = value
		queue_redraw()

var highlighted_region: Region = null:
	set(value):
		highlighted_region = value
		queue_redraw()

signal cell_clicked(cell_index: int, button: int)

@export_group("Display Settings")
@export var auto_scale: bool = true:
	set(value):
		auto_scale = value
		queue_redraw()

@export var margin: float = 10.0:
	set(value):
		margin = value
		queue_redraw()

@export_group("Map Shape")
@export var show_map_shape: bool = true:
	set(value):
		show_map_shape = value
		queue_redraw()

@export var shape_fill_color: Color = Color(0.5, 0.7, 0.9, 0.7):
	set(value):
		shape_fill_color = value
		queue_redraw()

@export var shape_outline_color: Color = Color.BLACK:
	set(value):
		shape_outline_color = value
		queue_redraw()

@export var shape_outline_width: float = 1.0:
	set(value):
		shape_outline_width = value
		queue_redraw()

@export var use_random_colors: bool = true:
	set(value):
		use_random_colors = value
		queue_redraw()

@export_group("Points")
@export var show_points: bool = true:
	set(value):
		show_points = value
		queue_redraw()

@export var point_color: Color = Color.RED:
	set(value):
		point_color = value
		queue_redraw()

@export var point_radius: float = 4.0:
	set(value):
		point_radius = value
		queue_redraw()

@export var point_outline_color: Color = Color.WHITE:
	set(value):
		point_outline_color = value
		queue_redraw()

@export var point_outline_width: float = 1.0:
	set(value):
		point_outline_width = value
		queue_redraw()

@export_group("Delaunay")
@export var show_delaunay: bool = false:
	set(value):
		show_delaunay = value
		queue_redraw()

@export var delaunay_fill_enabled: bool = false:
	set(value):
		delaunay_fill_enabled = value
		queue_redraw()

@export var delaunay_fill_color: Color = Color(1.0, 0.5, 0.5, 0.3):
	set(value):
		delaunay_fill_color = value
		queue_redraw()

@export var delaunay_random_colors: bool = true:
	set(value):
		delaunay_random_colors = value
		queue_redraw()

@export var delaunay_outline_color: Color = Color.RED:
	set(value):
		delaunay_outline_color = value
		queue_redraw()

@export var delaunay_outline_width: float = 1.0:
	set(value):
		delaunay_outline_width = value
		queue_redraw()

@export_group("Voronoi")
@export var show_voronoi: bool = false:
	set(value):
		show_voronoi = value
		queue_redraw()

@export var voronoi_fill_enabled: bool = true:
	set(value):
		voronoi_fill_enabled = value
		queue_redraw()

@export var voronoi_fill_color: Color = Color(0.8, 0.9, 1.0, 0.3):
	set(value):
		voronoi_fill_color = value
		queue_redraw()

@export var voronoi_outline_color: Color = Color.BLUE:
	set(value):
		voronoi_outline_color = value
		queue_redraw()

@export var voronoi_outline_width: float = 1.0:
	set(value):
		voronoi_outline_width = value
		queue_redraw()

@export var voronoi_random_colors: bool = true:
	set(value):
		voronoi_random_colors = value
		queue_redraw()

@export_group("Regions")
@export var region_outline_color: Color = Color.BLACK:
	set(value):
		region_outline_color = value
		queue_redraw()

@export var region_outline_width: float = 2.0:
	set(value):
		region_outline_width = value
		queue_redraw()

@export var highlighted_outline_color: Color = Color.YELLOW:
	set(value):
		highlighted_outline_color = value
		queue_redraw()

@export var highlighted_outline_width: float = 2.0:
	set(value):
		highlighted_outline_width = value
		queue_redraw()

func _on_province_map_changed() -> void:
	queue_redraw()

func _notification(what: int) -> void:
	if what == NOTIFICATION_RESIZED:
		queue_redraw()

func _gui_input(event: InputEvent) -> void:
	if not province_map or not province_map.cells:
		return
	if event is InputEventMouseButton and event.pressed:
		var cell_index: int = get_cell_at_position(event.position)
		if cell_index != -1:
			cell_clicked.emit(cell_index, event.button_index)

func get_cell_at_position(screen_pos: Vector2) -> int:
	if not province_map:
		return -1
	var transform_data: Dictionary = _calculate_transform()
	var map_pos: Vector2 = (screen_pos - transform_data.offset) / transform_data.scale
	for cell_index: int in range(province_map.cells.size()):
		var vertices: Array = province_map.cells[cell_index]
		if vertices.size() < 3:
			continue
		var polygon: PackedVector2Array = PackedVector2Array()
		for vertex: Vector2 in vertices:
			polygon.append(vertex)
		if Geometry2D.is_point_in_polygon(map_pos, polygon):
			return cell_index
	return -1

func _draw() -> void:
	if not province_map:
		return

	var scale: float = 1.0
	var offset: Vector2 = Vector2.ZERO
	if auto_scale and province_map.size != Vector2.ZERO:
		var transform_data: Dictionary = _calculate_transform()
		scale = transform_data.scale
		offset = transform_data.offset

	if show_map_shape and province_map.map_shape:
		_draw_map_shape(scale, offset)

	match render_mode:
		RenderMode.ALL_CELLS:
			if province_map.cells:
				_draw_all_cells(scale, offset)
		RenderMode.REGIONS_ONLY:
			if province_map.regions and province_map.cells:
				_draw_regions_filled(scale, offset)
		RenderMode.REGIONS_WITH_CELLS:
			if province_map.cells:
				_draw_regions_with_cells(scale, offset)

	if show_voronoi and province_map.cells:
		_draw_voronoi(scale, offset)

	if show_delaunay and province_map.delauny_triangles:
		_draw_delaunay(scale, offset)

	if show_points and province_map.points:
		_draw_points(scale, offset)

func _draw_map_shape(scale: float, offset: Vector2) -> void:
	for i: int in range(province_map.map_shape.size()):
		var polygon: PackedVector2Array = province_map.map_shape[i]
		if polygon.size() < 3:
			continue
		var transformed: PackedVector2Array = PackedVector2Array()
		for point: Vector2 in polygon:
			transformed.append(point * scale + offset)
		var color: Color = shape_fill_color
		if use_random_colors:
			color = Color.from_hsv(fmod(i * 0.618033988749895, 1.0), 0.6, 0.9, 0.7)
		draw_colored_polygon(transformed, color)
		draw_polyline(transformed, shape_outline_color, shape_outline_width, true)

func _draw_points(scale: float, offset: Vector2) -> void:
	for point: Vector2 in province_map.points:
		var transformed_point: Vector2 = point * scale + offset
		if point_outline_width > 0:
			draw_circle(transformed_point, point_radius + point_outline_width, point_outline_color)
		draw_circle(transformed_point, point_radius, point_color)

func _draw_delaunay(scale: float, offset: Vector2) -> void:
	for triangle: Array in province_map.delauny_triangles:
		if triangle.size() != 3:
			continue
		var transformed: PackedVector2Array = PackedVector2Array()
		for vertex: Vector2 in triangle:
			transformed.append(vertex * scale + offset)
		var center: Vector2 = (triangle[0] + triangle[1] + triangle[2]) / 3.0
		if delaunay_fill_enabled:
			var color: Color = delaunay_fill_color
			if delaunay_random_colors:
				color = vector2_to_color_hsv(center)
			draw_colored_polygon(transformed, color)
		if delaunay_outline_width > 0:
			draw_polyline(transformed, delaunay_outline_color, delaunay_outline_width, true)

func _draw_voronoi(scale: float, offset: Vector2) -> void:
	for cell_index: int in range(province_map.cells.size()):
		var vertices: Array = province_map.cells[cell_index]
		if vertices.size() < 3:
			continue
		var center: Vector2 = Vector2.ZERO
		for vertex: Vector2 in vertices:
			center += vertex
		center /= vertices.size()
		var transformed: PackedVector2Array = PackedVector2Array()
		for vertex: Vector2 in vertices:
			transformed.append(vertex * scale + offset)
		if voronoi_fill_enabled:
			var color: Color = voronoi_fill_color
			if voronoi_random_colors:
				color = vector2_to_color_hsv(center)
			draw_colored_polygon(transformed, color)
		if voronoi_outline_width > 0:
			draw_polyline(transformed, voronoi_outline_color, voronoi_outline_width, true)

# ALL_CELLS: all cells with borders, region cells colored by region
func _draw_all_cells(scale: float, offset: Vector2) -> void:
	var cell_region_map: Dictionary = _build_cell_region_map()
	for cell_index: int in range(province_map.cells.size()):
		var vertices: Array = province_map.cells[cell_index]
		if vertices.size() < 3:
			continue
		var transformed: PackedVector2Array = _transform_vertices(vertices, scale, offset)
		var color: Color
		if cell_index in cell_region_map:
			color = cell_region_map[cell_index].color
		elif voronoi_random_colors:
			color = vector2_to_color_hsv(_cell_center(vertices))
		else:
			color = voronoi_fill_color
		draw_colored_polygon(transformed, color)
		if voronoi_outline_width > 0:
			draw_polyline(transformed, voronoi_outline_color, voronoi_outline_width, true)

# REGIONS_ONLY: filled regions, selected region brightened, no cell borders
func _draw_regions_filled(scale: float, offset: Vector2) -> void:
	for region: Region in province_map.regions:
		if not region or region.cell_indices.is_empty():
			continue
		var is_highlighted: bool = (region == highlighted_region)
		for cell_index: int in region.cell_indices:
			if cell_index < 0 or cell_index >= province_map.cells.size():
				continue
			var vertices: Array = province_map.cells[cell_index]
			if vertices.size() < 3:
				continue
			var transformed: PackedVector2Array = _transform_vertices(vertices, scale, offset)
			var color: Color = region.color.lightened(0.3) if is_highlighted else region.color
			draw_colored_polygon(transformed, color)

# REGIONS_WITH_CELLS: all cells + borders, highlighted region gets distinct outline
func _draw_regions_with_cells(scale: float, offset: Vector2) -> void:
	var cell_region_map: Dictionary = _build_cell_region_map()
	for cell_index: int in range(province_map.cells.size()):
		var vertices: Array = province_map.cells[cell_index]
		if vertices.size() < 3:
			continue
		var transformed: PackedVector2Array = _transform_vertices(vertices, scale, offset)
		var color: Color
		var is_in_highlighted: bool = false
		if cell_index in cell_region_map:
			var region: Region = cell_region_map[cell_index]
			color = region.color
			is_in_highlighted = (region == highlighted_region)
		elif voronoi_random_colors:
			color = vector2_to_color_hsv(_cell_center(vertices))
		else:
			color = voronoi_fill_color
		draw_colored_polygon(transformed, color)
		var outline_c: Color = highlighted_outline_color if is_in_highlighted else region_outline_color
		var outline_w: float = highlighted_outline_width if is_in_highlighted else region_outline_width
		if outline_w > 0:
			draw_polyline(transformed, outline_c, outline_w, true)

func _build_cell_region_map() -> Dictionary:
	var map: Dictionary = {}
	for region: Region in province_map.regions:
		if not region or region.cell_indices.is_empty():
			continue
		for cell_index: int in region.cell_indices:
			map[cell_index] = region
	return map

func _transform_vertices(vertices: Array, scale: float, offset: Vector2) -> PackedVector2Array:
	var transformed: PackedVector2Array = PackedVector2Array()
	for vertex: Vector2 in vertices:
		transformed.append(vertex * scale + offset)
	return transformed

func _cell_center(vertices: Array) -> Vector2:
	var center: Vector2 = Vector2.ZERO
	for vertex: Vector2 in vertices:
		center += vertex
	return center / vertices.size()

func vector2_to_color_hsv(vec: Vector2) -> Color:
	var hash_value: int = hash(vec)
	var hue: float = (hash_value % 360) / 360.0
	var saturation: float = 0.6 + (((hash_value >> 8) % 100) / 250.0)
	var value: float = 0.7 + (((hash_value >> 16) % 100) / 333.0)
	return Color.from_hsv(hue, saturation, value)

func _calculate_transform() -> Dictionary:
	if not province_map or province_map.size == Vector2.ZERO:
		return {"scale": 1.0, "offset": Vector2.ZERO}
	var available_size: Vector2 = size - Vector2(margin * 2, margin * 2)
	var scale: float = min(available_size.x / province_map.size.x, available_size.y / province_map.size.y)
	var offset: Vector2 = (size - province_map.size * scale) / 2.0
	return {"scale": scale, "offset": offset}
