extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -350
@onready var animationPlayer=$AnimationPlayer
@onready var sprite2D=$Sprite2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D



func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		audio_stream_player_2d.play()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
		
		

	move_and_slide()
	
	animation(direction)
	
	if direction ==1:
		sprite2D.flip_h = false
	elif direction ==-1:
		sprite2D.flip_h = true
		
func animation(direction):
	if is_on_floor():
		if direction ==0:
			animationPlayer.play("idle")
		else:
			animationPlayer.play("correr")
			
		
		
