extends TextureRect

class_name skill_holder_class

@onready var skill_tooltip = $SkillTooltip
@onready var skill_tooltip_label = $SkillTooltip/Skill_tooltip_label


func _on_mouse_entered():
	skill_tooltip.visible = true
	


func _on_mouse_exited():
	skill_tooltip.visible = false
