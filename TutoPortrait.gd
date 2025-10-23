extends TextureRect




func _input(event):
	if event is InputEventMouseMotion and self.visible == true:
		var self_shader = self.material
		#var mail_open_shader = mail_open.material
		var mouse_pos = get_global_mouse_position()
		var self_pos = self.global_position
		self_pos.x += size.x/2
		self_pos.y += size.y/2
		
		
		self_shader.set("shader_parameter/y_rot" , (mouse_pos.x - self_pos.x)/20)
		self_shader.set("shader_parameter/x_rot" , (self_pos.y - mouse_pos.y)/20)
		
		#mail_open_shader.set("shader_parameter/y_rot" , (mouse_pos.x - self_pos.x)/20)
		#mail_open_shader.set("shader_parameter/x_rot" , (self_pos.y - mouse_pos.y)/20)
		
