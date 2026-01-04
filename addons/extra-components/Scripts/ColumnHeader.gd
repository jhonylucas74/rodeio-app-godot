extends Panel

@export var label : Label
@export var sort_button : Button

func set_label(name) -> void:
	label.text = name

func set_sort_visibility(show) -> void:
	sort_button.visible = show
