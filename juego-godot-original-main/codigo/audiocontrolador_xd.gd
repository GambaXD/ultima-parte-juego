extends Node

@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

func play_music():
	audio_stream_player_2d.play()
