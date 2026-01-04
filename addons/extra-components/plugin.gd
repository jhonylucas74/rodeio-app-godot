@tool
extends EditorPlugin

func _enable_plugin() -> void:
	# Add autoloads here.
	pass

func _disable_plugin() -> void:
	# Remove autoloads here.
	pass

func _enter_tree() -> void:
	add_custom_type("Table", "MarginContainer", preload("res://addons/extra-components/Scripts/Table.gd"), preload("res://addons/extra-components/Icons/table.png"))

func _exit_tree() -> void:
	remove_custom_type("Table")
