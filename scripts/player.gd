extends CharacterBody2D

const SPEED = 130.0
const JUMP_VELOCITY = -300.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D



func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	var left = Input.is_action_pressed("move_left") or Input.is_action_pressed("a")
	var right = Input.is_action_pressed("move_right") or Input.is_action_pressed("d")
	var direction = 0
	if right:
		direction += 1
	if left:
		direction -= 1
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = 0
	# Handle jump.
	
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
			animated_sprite.flip_h = true
	
	#Play Animation
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")	
		
	
		
	
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	move_and_slide()
