extends TextureRect

class_name EventHolder


@onready var main_screen = $"../../../.."

@onready var tooltip_label = $tooltip/tooltip_label

@onready var tooltip = $tooltip


var connected_event : Event = null


func _on_mouse_entered():
	tooltip.visible = true
	
	


func _on_mouse_exited():
	tooltip.visible = false
