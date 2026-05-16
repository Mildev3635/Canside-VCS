@tool
class_name MapShapeEditor extends BaseSubEditor

@export var polygon_display: PolygonDisplay
@export var notice_label: Label

func _can_drop_data(at_position: Vector2, data: Variant) -> bool:
	if typeof(data) == TYPE_DICTIONARY and data is Dictionary:
		var data_dict: Dictionary = data as Dictionary
		if data_dict.has("files") and data_dict["files"] is PackedStringArray:
			var files: Array = data_dict["files"]
			if files.size() > 0:
				var file_path: String = files[0] as String
				var extension: String = file_path.get_extension().to_lower()
				return extension in ["png", "jpg", "jpeg", "bmp", "webp", "svg"]
	return false

func _drop_data(at_position: Vector2, data: Variant) -> void:
	if typeof(data) == TYPE_DICTIONARY and data is Dictionary:
		var data_dict: Dictionary = data as Dictionary
		if data_dict.has("files") and data_dict["files"] is PackedStringArray:
			var files: PackedStringArray = data_dict["files"]
			if files.size() > 0:
				var file_path: String = files[0] as String
				_load_image(file_path)

func _load_image(path: String) -> void:
	var texture: Texture2D = load(path)
	
	if province_map:
		create_map_shape(texture.get_image())


func create_map_shape(image: Image) -> void:
	var bitmap: BitMap = BitMap.new()
	bitmap.create_from_image_alpha(image)
	province_map.map_shape = bitmap.opaque_to_polygons(Rect2(Vector2.ZERO, bitmap.get_size()))
	province_map.size = bitmap.get_size()

func update_display() -> void:
	polygon_display.polygons = province_map.map_shape
	polygon_display.original_size = province_map.size
	
	notice_label.visible = province_map.map_shape.is_empty()

