extends RichTextLabel
@onready var animation_player = $AnimationPlayer

func shake():
	animation_player.play("shake_vertical")


func shake_hori():
	animation_player.play("shake_horizontal")
