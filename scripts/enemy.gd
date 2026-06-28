extends CharacterBody2D

const GRAVITY = 1300.0

func _physics_process(delta: float):
	# Apply gravity
	if not is_on_floor():
		velocity.y += GRAVITY * delta
		velocity.y = min(velocity.y, 900.0)

	var speed = get_meta("speed", 70.0)
	var patrol_left = get_meta("patrol_left", position.x - 100.0)
	var patrol_right = get_meta("patrol_right", position.x + 100.0)
	var facing = get_meta("facing", 1.0)

	velocity.x = facing * speed

	move_and_slide()

	# Reverse direction at patrol bounds
	if position.x <= patrol_left:
		set_meta("facing", 1.0)
	elif position.x >= patrol_right:
		set_meta("facing", -1.0)

	# Update visual facing
	var visual = get_node_or_null("Visual")
	if visual:
		if get_meta("facing", 1.0) < 0:
			visual.position.x = 14
			visual.scale.x = -1
		else:
			visual.position.x = -14
			visual.scale.x = 1

func take_damage():
	queue_free()
