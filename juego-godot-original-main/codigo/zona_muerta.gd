extends Area2D

@onready var tiempo: Timer = $tiempo

func _on_body_entered(body: Node2D) -> void:
	print("perdiste")
	tiempo.start()
	
	
	
func _on_tiempo_timeout() -> void:
		get_tree().reload_current_scene()
	
