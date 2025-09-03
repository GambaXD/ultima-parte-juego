extends CollisionShape2D

const DIALOGO_2 = preload("res://dialogos/dialogo_2.dialogue")

var is_player_close = false
var is_dialogue_active = false

func _ready():
	DialogueManager.dialogue_started.connect(_on_dialogue_started)
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
	
	
	



func _on_area_2d_area_exited(area):
	is_player_close = true
	
func _on_dialogue_started(dialogue):
	is_dialogue_active = true

func _on_dialogue_ended(dialogue):
	await get_tree().create_timer(5).timeout
	is_dialogue_active = false
	
func _process(delta):
	if is_player_close and not is_dialogue_active:
		DialogueManager.show_dialogue_balloon(DIALOGO_2)
	


func _on_pensar_area_area_entered(area: Area2D) -> void:
	pass # Replace with function body.
