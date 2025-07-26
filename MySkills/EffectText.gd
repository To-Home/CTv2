extends RichTextLabel

@export var passivebutton: MyPassiveButton
func tween_self(text_color: Color, displayed_text: String):
	print(self, "MY SELF,,,,,,,")
	
	
	self.modulate = Color(1,1,1,0)
	self.modulate = Color(1,1,1,1)
	
	self.add_theme_color_override("default_color", text_color)
	self.text = "[center]" + displayed_text
	
	self.global_position.y = self.global_position.y -(self.get_content_height() +5)
	print(self, "MY SELF 2,,,,,,,")
#	var effect_tween = self.create_tween()
#	#effect_tween.set_trans(Tween.TRANS_EXPO)
#	effect_tween.tween_property(self, "modulate:a", 0, 3*Engine.time_scale).set_trans(Tween.TRANS_CIRC)
#	effect_tween.play()


	await get_tree().create_timer(3*Engine.time_scale).timeout
	
	
	queue_free()
