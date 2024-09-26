extends Control


@onready var tooltip = $tooltip
@onready var tooltip_label = $tooltip/tooltip_label






func _on_exp_progress_mouse_entered():
	tooltip.visible = true


func _on_exp_progress_mouse_exited():
	tooltip.visible = false




func _on_level_up_button_mouse_entered():
	tooltip.visible = true


func _on_level_up_button_mouse_exited():
	tooltip.visible = false
