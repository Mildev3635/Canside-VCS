@tool
class_name CellsEditor extends BaseSubEditor

@export var display: ProvinceMapDisplay
@export var notice_label: Label

@export var horizonal_points_spinbox: SpinBox
@export var vertical_points_spinbox: SpinBox

@export var generate_points_button: Button
@export var popup_button: Button

@export var cells_generator_scene: PackedScene
var cells_generator: CellsGenerator

func _enter_tree() -> void:
	super._enter_tree()
	generate_points_button.pressed.connect(generate_grid)
	popup_button.pressed.connect(show_generator_window)

	cells_generator = cells_generator_scene.instantiate()
	cells_generator.theme = ThemeDB.get_default_theme()

func _exit_tree() -> void:
	super._exit_tree()
	generate_points_button.pressed.disconnect(generate_grid)
	popup_button.pressed.disconnect(show_generator_window)
	cells_generator.free()

func update_display() -> void:
	display.province_map = province_map

func generate_grid() -> void:
	province_map.points = PointGenerator.grid_points(
		int(horizonal_points_spinbox.value), int(vertical_points_spinbox.value), province_map.size
	)

func show_generator_window() -> void:
	if cells_generator.get_parent() != null:
		return

	cells_generator._init_generator(province_map)
	EditorInterface.popup_dialog_centered(cells_generator, Vector2i(600, 400))

