extends Area2D
@export var escena:String

func _on_body_entered(body):
	if body.name == "jugador":
		get_tree().change_scene_to_file("res://escenas/"+escena+".tscn")
