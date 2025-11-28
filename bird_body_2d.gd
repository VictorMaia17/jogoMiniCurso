extends CharacterBody2D


@export var gravity = 800;
@export var jump_force = -280;

func _physics_process(delta):
	# Add the gravity.
	velocity.y += gravity * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump"):
		velocity.y = jump_force

	move_and_slide()
