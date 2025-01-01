extends Panel


class_name gen_panel


@onready var animation_player = $AnimationPlayer
@onready var audio_stream_player = $AudioStreamPlayer

func bounce():
	animation_player.play("bounce")
	audio_stream_player.play()
