extends RichTextLabel

func _ready():
	self.fit_content = true
	
	var t= false
	var stopper = 0
	var maxstopper = self["theme_override_font_sizes/normal_font_size"]
	if self.has_theme_font_size_override("normal_font_size") == true:
			
		while self.get_line_count() > 1 and stopper <= maxstopper:
			var cur_size = self["theme_override_font_sizes/normal_font_size"]
			self.add_theme_font_size_override("normal_font_size", cur_size - 1)
			self.position.y += 0.5
			t = true
			stopper += 1
			
#	else:
#		while self.get_line_count() > 1 and stopper <= 20:
#			self.add_theme_font_size_override("normal_font_size", 20)
#			var cur_size = 20
#			self.add_theme_font_size_override("normal_font_size", cur_size - 1)
#			self.position.y += 0.5
#			t = true
#			stopper += 1
		
		
	if t == true:
		var cur_size = self["theme_override_font_sizes/normal_font_size"]
		self.add_theme_font_size_override("normal_font_size", cur_size - 2)
		self.position.y += 1
