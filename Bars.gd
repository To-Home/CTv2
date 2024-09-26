extends Node2D


@onready var stock_parent = $"../.."


var linked_lines : Array


var x_pos_modifier = 0

func update_linked_lines():
	var index_no = 0
	var current_line
	
	for x in linked_lines.size():
		
		current_line = linked_lines[index_no]

		
		current_line.global_position.x -= x_pos_modifier
		index_no += 1
		
func update_linked_lines_y(y_pos_modifier):
	var index_no = 0
	var current_line
	
	for x in linked_lines.size():
		
		current_line = linked_lines[index_no]

		
		current_line.global_position.y += y_pos_modifier
		index_no += 1
		
func update_lines_scale(width_diff):
	var index_no = 0
	var current_line
	
	for x in linked_lines.size():
		
		current_line = linked_lines[index_no]

		
		current_line.scale *= width_diff
		
		index_no += 1
		
func update_lines_scale_y(modifier):
	var index_no = 0
	var current_line
	
	for x in linked_lines.size():
		
		current_line = linked_lines[index_no]

		
		current_line.scale.y = modifier
		
		index_no += 1
		
func invisble_lines():
	var index_no = 0
	var current_line
	
	for x in linked_lines.size():
		
		current_line = linked_lines[index_no]

		
		current_line.visible = false
		
		index_no += 1

func visble_lines():
	var index_no = 0
	var current_line
	
	for x in linked_lines.size():
		
		current_line = linked_lines[index_no]

		
		current_line.visible = true
		
		index_no += 1

func delete_all_lines():
	var index_no = 0
	var current_line
	
	for x in linked_lines.size():
		
		current_line = linked_lines[index_no]

		linked_lines.erase(current_line)
		current_line.queue_free()
		
			
		#index_no += 1
