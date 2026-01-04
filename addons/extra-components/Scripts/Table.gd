@tool
extends MarginContainer
var margin_value = 8
@export var table_shape: TableShape
var _vbox = VBoxContainer
var _hbox: HBoxContainer
var data = []
var empty_state


func _enter_tree() -> void:
	add_theme_constant_override("margin_top", margin_value)
	add_theme_constant_override("margin_bottom", margin_value)
	# The table background
	var bg_scene = preload("res://addons/extra-components/components/TableBackground.tscn")
	var bg = bg_scene.instantiate()
	add_child(bg)
	# Main Vertical container
	_vbox = VBoxContainer.new()
	# Horizontal container for the columns
	_hbox = HBoxContainer.new()
	
	_vbox.add_child(_hbox)
	add_child(_vbox)
	_render_header()
	_check_empty_state()
	

func _check_empty_state():
	var empty_state_scene = preload("res://addons/extra-components/components/EmptyState.tscn")
	
	if data.size() == 0:
		var empty_s = empty_state_scene.instantiate()
		_vbox.add_child(empty_s)

func _clean_table() -> void:
	_hbox.queue_free_children()

func _render_header() -> void:
	var column_header_scene = preload("res://addons/extra-components/components/ColumnHeader.tscn")
	for column in table_shape.columns:
		var vbox = VBoxContainer.new()
		vbox.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var header = column_header_scene.instantiate()
		header.set_label(column.label)
		header.set_sort_visibility(column.sortable)

		vbox.add_child(header)
		_hbox.add_child(vbox)
