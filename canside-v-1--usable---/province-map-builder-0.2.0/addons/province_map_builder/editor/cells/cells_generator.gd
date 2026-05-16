@tool
class_name CellsGenerator extends Window


@export var display: ProvinceMapDisplay

@export var points_range: Range
@export var relaxation_range: Range
@export var seed_spinbox: SpinBox
@export var randomize_seed_button: Button
@export var save_button: Button

@export var generate_points_button: Button
@export var apply_relaxation_button: Button
@export var generate_delauny_button: Button
@export var generate_voronoi_button: Button
@export var redraw_button: Button

var original_province_map: ProvinceMap
var working_province_map: ProvinceMap
var rng: RandomNumberGenerator = RandomNumberGenerator.new()

func _ready() -> void:
	set_unparent_when_invisible(true)
	close_requested.connect(close_window)

	points_range.value_changed.connect(generate)
	seed_spinbox.value_changed.connect(func(_value): generate(int(points_range.value)))
	relaxation_range.value_changed.connect(func(_value): generate(int(points_range.value)))
	save_button.pressed.connect(_on_save_pressed)
	randomize_seed_button.pressed.connect(_on_randomize_seed_pressed)

	generate_points_button.pressed.connect(func(): generate_random_points(int(points_range.value)))
	apply_relaxation_button.pressed.connect(func(): apply_lloyd_relaxation(int(relaxation_range.value)))
	generate_delauny_button.pressed.connect(generate_delauny)
	generate_voronoi_button.pressed.connect(generate_voronoi)
	redraw_button.pressed.connect(display.queue_redraw)

func _init_generator(province_map: ProvinceMap) -> void:
	original_province_map = province_map
	working_province_map = province_map.duplicate(true)
	display.province_map = working_province_map
	working_province_map.regions = []
	generate(int(points_range.value))

func generate(points_amount: int) -> void:
	generate_random_points(points_amount)
	apply_lloyd_relaxation(int(relaxation_range.value))
	generate_delauny()
	generate_voronoi()
	display.queue_redraw()

func generate_random_points(points_amount: int) -> void:
	rng.seed = int(seed_spinbox.value)
	working_province_map.points = PointGenerator.random_points(points_amount, working_province_map.size, rng)

func apply_lloyd_relaxation(iterations: int) -> void:
	working_province_map.points = LloydRelaxation.relax(
		working_province_map.points, working_province_map.map_shape, iterations, working_province_map.size
	)

func generate_delauny() -> void:
	working_province_map.delauny_triangles = DelaunayBuilder.build_triangles(
		working_province_map.points, working_province_map.map_shape
	)

func generate_voronoi() -> void:
	working_province_map.cells = VoronoiBuilder.build_cells(
		working_province_map.points, working_province_map.map_shape
	)

func close_window() -> void:
	hide()

func _on_save_pressed() -> void:
	original_province_map.points = working_province_map.points.duplicate()
	original_province_map.delauny_triangles = working_province_map.delauny_triangles.duplicate()
	original_province_map.cells = working_province_map.cells.duplicate(true)
	close_window()

func _on_randomize_seed_pressed() -> void:
	seed_spinbox.value = randi()
