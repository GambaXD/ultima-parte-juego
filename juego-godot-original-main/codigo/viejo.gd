extends CharacterBody2D

const DIALOGO_1 = preload("res://dialogos/dialogo_1.dialogue")

var is_player_close = false
var is_dialogue_active = false

func _ready():
	DialogueManager.dialogue_started.connect(_on_dialogue_started)
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
func _process(delta):
	if is_player_close and Input.is_action_just_pressed("ui_accept") and not is_dialogue_active:
		DialogueManager.show_dialogue_balloon(DIALOGO_1)



func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta


	


func _on_area_2d_area_entered(area):
	is_player_close = true


func _on_area_2d_area_exited(area):
	is_player_close = true
	
func _on_dialogue_started(dialogue):
	is_dialogue_active = true

func _on_dialogue_ended(dialogue):
	await get_tree().create_timer(5).timeout
	is_dialogue_active = false
