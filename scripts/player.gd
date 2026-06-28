extends CharacterBody2D

const SPEED = 260.0
const JUMP_VELOCITY = -520.0
const GRAVITY = 1300.0
const MAX_JUMPS = 2
const COYOTE_TIME = 0.15
const JUMP_BUFFER_TIME = 0.12
const DASH_SPEED = 550.0
const DASH_DURATION = 0.14
const DASH_COOLDOWN = 0.9

signal died
signal coin_collected(value: int)

var jumps_left: int = MAX_JUMPS
var coyote_timer: float = 0.0
var jump_buffer: float = 0.0
var is_dashing: bool = false
var dash_timer: float = 0.0
var dash_cooldown: float = 0.0
var dash_dir: float = 1.0
var was_on_floor: bool = false
var facing: float = 1.0
var dead: bool = false

func _physics_process(delta: float):
	if dead:
		return

	# Apply gravity
	if not is_on_floor():
		velocity.y += GRAVITY * delta
		velocity.y = min(velocity.y, 900.0)

	# Coyote time tracking
	if is_on_floor():
		jumps_left = MAX_JUMPS
		coyote_timer = COYOTE_TIME
		was_on_floor = true
	else:
		if was_on_floor:
			was_on_floor = false
		coyote_timer -= delta

	# Jump buffer
	jump_buffer -= delta
	if Input.is_action_just_pressed("ui_accept"):
		jump_buffer = JUMP_BUFFER_TIME

	# Also support W / Up arrow mapped to ui_up
	if Input.is_action_just_pressed("ui_up"):
		jump_buffer = JUMP_BUFFER_TIME

	# Perform jump
	if jump_buffer > 0.0:
		if is_on_floor() or coyote_timer > 0.0:
			velocity.y = JUMP_VELOCITY
			jumps_left = MAX_JUMPS - 1
			jump_buffer = 0.0
			coyote_timer = 0.0
		elif jumps_left > 0:
			velocity.y = JUMP_VELOCITY * 0.88
			jumps_left -= 1
			jump_buffer = 0.0

	# Variable jump height (release early = shorter jump)
	if (Input.is_action_just_released("ui_accept") or Input.is_action_just_released("ui_up")) and velocity.y < -200:
		velocity.y *= 0.45

	# Horizontal movement
	var dir = Input.get_axis("ui_left", "ui_right")
	if dir != 0.0:
		facing = sign(dir)

	# Dash input
	dash_cooldown -= delta
	if Input.is_key_pressed(KEY_SHIFT) and dash_cooldown <= 0.0 and not is_dashing:
		is_dashing = true
		dash_timer = DASH_DURATION
		dash_cooldown = DASH_COOLDOWN
		dash_dir = facing
		velocity.y = 0.0

	# Apply dash or normal movement
	if is_dashing:
		dash_timer -= delta
		velocity.x = dash_dir * DASH_SPEED
		if dash_timer <= 0.0:
			is_dashing = false
	else:
		if dir != 0.0:
			velocity.x = dir * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0.0, SPEED * 6.0 * delta)

	move_and_slide()

	# Check collisions for enemy stomping / contact damage
	for i in get_slide_collision_count():
		var col = get_slide_collision(i)
		var collider = col.get_collider()
		if collider == null:
			continue
		if collider.is_in_group("enemy"):
			var normal = col.get_normal()
			# Stomp: player moving downward and hit top of enemy
			if velocity.y > 0 and normal.y < -0.5:
				collider.take_damage()
				velocity.y = JUMP_VELOCITY * 0.6
				coin_collected.emit(20)
			else:
				# Side/bottom contact — player takes damage
				_die()
				return

	# Fall off screen = death
	if position.y > 900:
		_die()
		return

	# Update visual facing direction
	var visual = get_node_or_null("Visual")
	if visual:
		if facing < 0:
			visual.position.x = 14
			visual.scale.x = -1
		else:
			visual.position.x = -14
			visual.scale.x = 1

func _die():
	if dead:
		return
	dead = true
	died.emit()
