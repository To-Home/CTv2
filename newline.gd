extends Line2D

class_name newline


var linkedbar = null

func _process(delta):
	if linkedbar != null:
		self.global_position = linkedbar.global_position
