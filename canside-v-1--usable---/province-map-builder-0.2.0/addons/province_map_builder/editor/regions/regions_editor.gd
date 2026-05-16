@tool
class_name RegionEditor extends BaseSubEditor

@export var display: ProvinceMapDisplay

@export_group("Mode Buttons")
@export var create_mode_button: Button
@export var select_mode_button: Button
@export var edit_mode_button: Button

@export_group("Region Info Panel")
@export var region_info_panel: Control
@export var region_name_edit: LineEdit
@export var region_color_picker: ColorPickerButton
@export var region_cell_count_label: Label

@export_group("Notice Labels")
@export var no_selection_notice: Label
@export var create_mode_notice: Label
@export var edit_mode_notice: Label

var handler: RegionEditHandler

var _create_pressed: Callable
var _select_pressed: Callable
var _edit_pressed: Callable

func _enter_tree() -> void:
	super._enter_tree()

	handler = RegionEditHandler.new()
	handler.init(display, editor)
	handler.region_selected.connect(_on_region_selected)
	handler.region_modified.connect(_on_region_modified)

	_create_pressed = _on_mode_button_pressed.bind(RegionEditHandler.EditMode.CREATE_REGION)
	_select_pressed = _on_mode_button_pressed.bind(RegionEditHandler.EditMode.SELECT_REGION)
	_edit_pressed = _on_mode_button_pressed.bind(RegionEditHandler.EditMode.EDIT_REGION)
	create_mode_button.pressed.connect(_create_pressed)
	select_mode_button.pressed.connect(_select_pressed)
	edit_mode_button.pressed.connect(_edit_pressed)

	if region_name_edit:
		region_name_edit.text_changed.connect(_on_region_name_changed)
	if region_color_picker:
		region_color_picker.color_changed.connect(_on_region_color_changed)

	_on_mode_button_pressed(RegionEditHandler.EditMode.CREATE_REGION)

func _exit_tree() -> void:
	super._exit_tree()
	create_mode_button.pressed.disconnect(_create_pressed)
	select_mode_button.pressed.disconnect(_select_pressed)
	edit_mode_button.pressed.disconnect(_edit_pressed)
	if region_name_edit:
		region_name_edit.text_changed.disconnect(_on_region_name_changed)
	if region_color_picker:
		region_color_picker.color_changed.disconnect(_on_region_color_changed)

func update_display() -> void:
	display.province_map = province_map
	handler.reset()

func _on_mode_button_pressed(new_mode: RegionEditHandler.EditMode) -> void:
	# Edit button toggles back to select if already in edit mode
	if new_mode == RegionEditHandler.EditMode.EDIT_REGION and handler.edit_mode == RegionEditHandler.EditMode.EDIT_REGION:
		handler.set_edit_mode(RegionEditHandler.EditMode.SELECT_REGION)
	else:
		handler.set_edit_mode(new_mode)
	_update_mode_ui()

func _on_region_selected(region: Region) -> void:
	if not region and handler.edit_mode == RegionEditHandler.EditMode.EDIT_REGION:
		handler.set_edit_mode(RegionEditHandler.EditMode.CREATE_REGION)
	_update_mode_ui()
	_update_region_info_panel()

func _on_region_modified() -> void:
	if not handler.selected_region and handler.edit_mode == RegionEditHandler.EditMode.EDIT_REGION:
		handler.set_edit_mode(RegionEditHandler.EditMode.CREATE_REGION)
	_update_mode_ui()
	_update_region_info_panel()

func _update_mode_ui() -> void:
	var current_mode: RegionEditHandler.EditMode = handler.edit_mode
	var has_selected: bool = handler.selected_region != null

	create_mode_button.button_pressed = (current_mode == RegionEditHandler.EditMode.CREATE_REGION)
	select_mode_button.button_pressed = (current_mode == RegionEditHandler.EditMode.SELECT_REGION)
	edit_mode_button.button_pressed = (current_mode == RegionEditHandler.EditMode.EDIT_REGION)

	if current_mode == RegionEditHandler.EditMode.SELECT_REGION:
		edit_mode_button.visible = has_selected
	elif current_mode == RegionEditHandler.EditMode.EDIT_REGION:
		edit_mode_button.visible = true
	else:
		edit_mode_button.visible = false

	match current_mode:
		RegionEditHandler.EditMode.CREATE_REGION:
			if region_info_panel: region_info_panel.visible = false
			if no_selection_notice: no_selection_notice.visible = false
			if create_mode_notice: create_mode_notice.visible = true
			if edit_mode_notice: edit_mode_notice.visible = false

		RegionEditHandler.EditMode.SELECT_REGION:
			if has_selected:
				if region_info_panel: region_info_panel.visible = true
				if no_selection_notice: no_selection_notice.visible = false
				if create_mode_notice: create_mode_notice.visible = false
				if edit_mode_notice: edit_mode_notice.visible = false
				_update_region_info_panel()
			else:
				if region_info_panel: region_info_panel.visible = false
				if no_selection_notice: no_selection_notice.visible = true
				if create_mode_notice: create_mode_notice.visible = false
				if edit_mode_notice: edit_mode_notice.visible = false

		RegionEditHandler.EditMode.EDIT_REGION:
			if region_info_panel: region_info_panel.visible = true
			if no_selection_notice: no_selection_notice.visible = false
			if create_mode_notice: create_mode_notice.visible = false
			if edit_mode_notice: edit_mode_notice.visible = true
			_update_region_info_panel()

func _update_region_info_panel() -> void:
	var selected_region: Region = handler.selected_region
	if not selected_region:
		if region_name_edit:
			region_name_edit.text = "No region selected"
			region_name_edit.editable = false
		if region_color_picker:
			region_color_picker.disabled = true
		if region_cell_count_label:
			region_cell_count_label.text = "Cells: 0"
		return
	if region_name_edit:
		region_name_edit.text = selected_region.name
		region_name_edit.editable = true
	if region_color_picker:
		region_color_picker.color = selected_region.color
		region_color_picker.disabled = false
	if region_cell_count_label:
		region_cell_count_label.text = "Cells: %d" % selected_region.cell_indices.size()

func _on_region_name_changed(new_name: String) -> void:
	if handler.selected_region:
		handler.selected_region.name = new_name

func _on_region_color_changed(new_color: Color) -> void:
	if handler.selected_region:
		handler.selected_region.color = new_color
		display.queue_redraw()
