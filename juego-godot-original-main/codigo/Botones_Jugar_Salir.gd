extends Button
func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://escenas/escena_0.tscn")

func _on_salir_pressed() -> void:
	get_tree().quit()
