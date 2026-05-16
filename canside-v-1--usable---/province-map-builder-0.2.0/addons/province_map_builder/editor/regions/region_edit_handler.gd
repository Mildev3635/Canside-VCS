@tool
class_name RegionEditHandler extends RefCounted

enum EditMode {
	CREATE_REGION,
	SELECT_REGION,
	EDIT_REGION,
}

signal region_selected(region: Region)
signal region_modified()

var edit_mode: EditMode = EditMode.CREATE_REGION
var selected_region: Region = null

var _display: ProvinceMapDisplay
var _editor: ProvinceMapEditor

func init(display: ProvinceMapDisplay, editor: ProvinceMapEditor) -> void:
	_display = display
	_editor = editor
	display.cell_clicked.connect(_on_cell_clicked)

func reset() -> void:
	selected_region = null
	set_edit_mode(EditMode.CREATE_REGION)

func set_edit_mode(mode: EditMode) -> void:
	edit_mode = mode
	if mode == EditMode.CREATE_REGION:
		selected_region = null
	_sync_display()

func _province_map() -> ProvinceMap:
	return _editor.province_map

func _sync_display() -> void:
	match edit_mode:
		EditMode.CREATE_REGION:
			_display.render_mode = ProvinceMapDisplay.RenderMode.ALL_CELLS
		EditMode.SELECT_REGION:
			_display.render_mode = ProvinceMapDisplay.RenderMode.REGIONS_ONLY
		EditMode.EDIT_REGION:
			_display.render_mode = ProvinceMapDisplay.RenderMode.REGIONS_WITH_CELLS
	_display.highlighted_region = selected_region

func _on_cell_clicked(cell_index: int, button: int) -> void:
	match edit_mode:
		EditMode.CREATE_REGION:
			if button == MOUSE_BUTTON_LEFT:
				_handle_create_region(cell_index)
		EditMode.SELECT_REGION:
			if button == MOUSE_BUTTON_LEFT:
				_handle_select_region(cell_index)
		EditMode.EDIT_REGION:
			if button == MOUSE_BUTTON_LEFT:
				_handle_add_cell(cell_index)
			elif button == MOUSE_BUTTON_RIGHT:
				_handle_remove_cell(cell_index)

func _handle_create_region(cell_index: int) -> void:
	if _get_region_for_cell(cell_index) != null:
		return
	var new_region := Region.new()
	new_region.name = "Region %d" % _province_map().regions.size()
	var initial_cells: Array[int] = [cell_index]
	new_region.cell_indices = initial_cells
	new_region.color = Color.from_hsv(randf(), 0.7, 0.9)
	_province_map().regions.append(new_region)
	selected_region = new_region
	edit_mode = EditMode.EDIT_REGION
	region_selected.emit(new_region)
	_sync_display()

func _handle_select_region(cell_index: int) -> void:
	var clicked_region: Region = _get_region_for_cell(cell_index)
	if clicked_region:
		selected_region = clicked_region
		region_selected.emit(clicked_region)
		_sync_display()

func _handle_add_cell(cell_index: int) -> void:
	if not selected_region or cell_index in selected_region.cell_indices:
		return
	for region: Region in _province_map().regions:
		if region != selected_region and cell_index in region.cell_indices:
			region.cell_indices.erase(cell_index)
	selected_region.cell_indices.append(cell_index)
	_cleanup_empty_regions()
	region_modified.emit()
	_sync_display()

func _handle_remove_cell(cell_index: int) -> void:
	if not selected_region or cell_index not in selected_region.cell_indices:
		return
	selected_region.cell_indices.erase(cell_index)
	if selected_region.cell_indices.is_empty():
		_province_map().regions.erase(selected_region)
		selected_region = null
	region_modified.emit()
	_sync_display()

func _cleanup_empty_regions() -> void:
	var to_remove: Array[Region] = []
	for region: Region in _province_map().regions:
		if region.cell_indices.is_empty():
			to_remove.append(region)
	for region: Region in to_remove:
		_province_map().regions.erase(region)

func _get_region_for_cell(cell_index: int) -> Region:
	for region: Region in _province_map().regions:
		if cell_index in region.cell_indices:
			return region
	return null
