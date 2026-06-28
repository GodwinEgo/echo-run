extends Node2D

const SCREEN_W = 1280
const SCREEN_H = 720

var score: int = 0
var lives: int = 3
var current_level: int = 1
var coins_total: int = 0
var coins_got: int = 0
var player_node: CharacterBody2D
var is_dead: bool = false
var game_over: bool = false
var level_complete: bool = false

# HUD references
var lbl_score: Label
var lbl_lives: Label
var lbl_level: Label
var lbl_center: Label
var hud_canvas: CanvasLayer

func _ready():
	_setup_hud()
	_load_level(current_level)

func _setup_hud():
	hud_canvas = CanvasLayer.new()
	hud_canvas.name = "HUD"
	hud_canvas.layer = 10
	add_child(hud_canvas)

	lbl_score = Label.new()
	lbl_score.add_theme_font_size_override("font_size", 22)
	lbl_score.add_theme_color_override("font_color", Color.WHITE)
	lbl_score.position = Vector2(16, 12)
	hud_canvas.add_child(lbl_score)

	lbl_lives = Label.new()
	lbl_lives.add_theme_font_size_override("font_size", 22)
	lbl_lives.add_theme_color_override("font_color", Color(1.0, 0.4, 0.4))
	lbl_lives.position = Vector2(SCREEN_W - 150, 12)
	hud_canvas.add_child(lbl_lives)

	lbl_level = Label.new()
	lbl_level.add_theme_font_size_override("font_size", 22)
	lbl_level.add_theme_color_override("font_color", Color(1.0, 0.85, 0.3))
	lbl_level.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_level.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	lbl_level.offset_bottom = 44
	hud_canvas.add_child(lbl_level)

	lbl_center = Label.new()
	lbl_center.add_theme_font_size_override("font_size", 28)
	lbl_center.add_theme_color_override("font_color", Color.WHITE)
	lbl_center.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_center.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	lbl_center.offset_left = -300
	lbl_center.offset_right = 300
	lbl_center.offset_top = -40
	lbl_center.offset_bottom = 40
	lbl_center.visible = false
	hud_canvas.add_child(lbl_center)

	_update_hud()

func _update_hud():
	lbl_score.text = "SCORE: " + str(score)
	lbl_lives.text = "Lives: " + str(lives)
	lbl_level.text = "LEVEL " + str(current_level)

func _load_level(lvl: int):
	coins_total = 0
	coins_got = 0
	is_dead = false
	level_complete = false
	lbl_center.visible = false

	# Remove old level nodes (keep HUD)
	for child in get_children():
		if child.name != "HUD":
			child.queue_free()

	await get_tree().process_frame

	# Background
	var bg = ColorRect.new()
	bg.color = Color(0.04, 0.07, 0.15, 1.0)
	bg.size = Vector2(SCREEN_W * 4, SCREEN_H)
	bg.position = Vector2(-SCREEN_W, 0)
	add_child(bg)

	match lvl:
		1: _create_level_1()
		2: _create_level_2()
		3: _create_level_3()

	_update_hud()

func _create_level_1():
	# Ground
	_add_platform(Vector2(0, 660), Vector2(1280, 60))
	# Platforms
	_add_platform(Vector2(150, 540), Vector2(180, 20))
	_add_platform(Vector2(380, 460), Vector2(160, 20))
	_add_platform(Vector2(580, 380), Vector2(140, 20))
	_add_platform(Vector2(760, 300), Vector2(160, 20))
	_add_platform(Vector2(960, 420), Vector2(200, 20))
	_add_platform(Vector2(1080, 200), Vector2(160, 20))
	# Coins
	_add_coin(Vector2(240, 510))
	_add_coin(Vector2(460, 430))
	_add_coin(Vector2(640, 350))
	_add_coin(Vector2(830, 270))
	_add_coin(Vector2(1050, 390))
	_add_coin(Vector2(1150, 170))
	_add_coin(Vector2(320, 630))
	_add_coin(Vector2(700, 630))
	# Enemies
	_add_enemy(Vector2(250, 628), 150, 380)
	_add_enemy(Vector2(980, 388), 960, 1160)
	# Player last
	player_node = _create_player(Vector2(100, 610))

func _create_level_2():
	# Floating platforms (more challenging)
	_add_platform(Vector2(0, 680), Vector2(250, 40))
	_add_platform(Vector2(310, 580), Vector2(180, 20))
	_add_platform(Vector2(530, 480), Vector2(150, 20))
	_add_platform(Vector2(720, 380), Vector2(180, 20))
	_add_platform(Vector2(940, 480), Vector2(160, 20))
	_add_platform(Vector2(1080, 340), Vector2(180, 20))
	_add_platform(Vector2(800, 260), Vector2(120, 20))
	_add_platform(Vector2(400, 300), Vector2(150, 20))
	_add_platform(Vector2(200, 200), Vector2(200, 20))
	# Coins
	for i in range(8):
		_add_coin(Vector2(100 + i * 140, 640 - (i % 3) * 120))
	# Enemies
	_add_enemy(Vector2(350, 548), 310, 490)
	_add_enemy(Vector2(760, 348), 720, 900)
	_add_enemy(Vector2(1100, 308), 1080, 1260)
	player_node = _create_player(Vector2(80, 630))

func _create_level_3():
	# Mix of everything + moving platform
	_add_platform(Vector2(0, 680), Vector2(300, 40))
	_add_platform(Vector2(400, 580), Vector2(200, 20))
	_add_platform(Vector2(680, 480), Vector2(150, 20))
	_add_platform(Vector2(900, 380), Vector2(200, 20))
	_add_platform(Vector2(600, 280), Vector2(150, 20))
	_add_platform(Vector2(300, 200), Vector2(200, 20))
	_add_platform(Vector2(1050, 240), Vector2(200, 20))
	# Moving platform
	_add_moving_platform(Vector2(500, 650), Vector2(160, 20), Vector2(500, 350), 80.0)
	# Coins
	_add_coin(Vector2(480, 550))
	_add_coin(Vector2(760, 450))
	_add_coin(Vector2(990, 350))
	_add_coin(Vector2(680, 250))
	_add_coin(Vector2(390, 170))
	_add_coin(Vector2(1130, 210))
	_add_coin(Vector2(150, 650))
	_add_coin(Vector2(1000, 640))
	# Enemies
	_add_enemy(Vector2(450, 548), 400, 600)
	_add_enemy(Vector2(920, 348), 900, 1100)
	_add_enemy(Vector2(320, 168), 300, 500)
	_add_enemy(Vector2(1070, 208), 1050, 1250)
	player_node = _create_player(Vector2(80, 630))

func _add_platform(pos: Vector2, size: Vector2) -> StaticBody2D:
	var body = StaticBody2D.new()
	body.position = pos

	var shape = CollisionShape2D.new()
	var rect = RectangleShape2D.new()
	rect.size = size
	shape.shape = rect
	shape.position = size / 2.0
	body.add_child(shape)

	var visual = ColorRect.new()
	visual.size = size
	visual.color = Color(0.15, 0.45, 0.18, 1.0)
	body.add_child(visual)

	# Top highlight stripe
	var top = ColorRect.new()
	top.size = Vector2(size.x, 4)
	top.color = Color(0.3, 0.75, 0.35, 1.0)
	body.add_child(top)

	add_child(body)
	return body

func _add_moving_platform(start: Vector2, size: Vector2, end_pos: Vector2, speed: float) -> AnimatableBody2D:
	var body = AnimatableBody2D.new()
	body.position = start
	body.set_meta("start_pos", start)
	body.set_meta("end_pos", end_pos)
	body.set_meta("speed", speed)
	body.set_meta("direction", 1.0)

	var shape = CollisionShape2D.new()
	var rect = RectangleShape2D.new()
	rect.size = size
	shape.shape = rect
	shape.position = size / 2.0
	body.add_child(shape)

	var visual = ColorRect.new()
	visual.size = size
	visual.color = Color(0.5, 0.3, 0.8, 1.0)
	body.add_child(visual)

	var top = ColorRect.new()
	top.size = Vector2(size.x, 4)
	top.color = Color(0.75, 0.55, 1.0, 1.0)
	body.add_child(top)

	add_child(body)
	return body

func _create_player(spawn_pos: Vector2) -> CharacterBody2D:
	var p = CharacterBody2D.new()
	p.name = "Player"
	p.position = spawn_pos
	p.add_to_group("player")

	var shape = CollisionShape2D.new()
	var capsule = CapsuleShape2D.new()
	capsule.radius = 14.0
	capsule.height = 28.0
	shape.shape = capsule
	shape.position = Vector2(0, -28)
	p.add_child(shape)

	var visual = ColorRect.new()
	visual.name = "Visual"
	visual.size = Vector2(28, 48)
	visual.color = Color(0.22, 0.55, 1.0, 1.0)
	visual.position = Vector2(-14, -56)
	p.add_child(visual)

	# Eye (decorative)
	var eye = ColorRect.new()
	eye.name = "Eye"
	eye.size = Vector2(6, 6)
	eye.color = Color.WHITE
	eye.position = Vector2(8, -50)
	p.add_child(eye)

	var script = load("res://scripts/player.gd")
	p.set_script(script)

	add_child(p)
	p.died.connect(_on_player_died)
	p.coin_collected.connect(_on_coin_collected)
	return p

func _add_enemy(pos: Vector2, patrol_left: float, patrol_right: float):
	var e = CharacterBody2D.new()
	e.position = pos
	e.add_to_group("enemy")
	e.set_meta("patrol_left", patrol_left)
	e.set_meta("patrol_right", patrol_right)
	e.set_meta("facing", 1.0)
	e.set_meta("speed", randf_range(60.0, 100.0))
	e.set_meta("health", 1)

	var shape = CollisionShape2D.new()
	var rect = RectangleShape2D.new()
	rect.size = Vector2(28, 28)
	shape.shape = rect
	shape.position = Vector2(0, -14)
	e.add_child(shape)

	var visual = ColorRect.new()
	visual.name = "Visual"
	visual.size = Vector2(28, 28)
	visual.color = Color(0.9, 0.15, 0.15, 1.0)
	visual.position = Vector2(-14, -28)
	e.add_child(visual)

	var eye = ColorRect.new()
	eye.size = Vector2(5, 5)
	eye.color = Color(1, 0.8, 0)
	eye.position = Vector2(6, -24)
	e.add_child(eye)

	var script = load("res://scripts/enemy.gd")
	e.set_script(script)
	add_child(e)

func _add_coin(pos: Vector2):
	var coin = Area2D.new()
	coin.position = pos
	coin.add_to_group("coin")

	var shape = CollisionShape2D.new()
	var circle = CircleShape2D.new()
	circle.radius = 10.0
	shape.shape = circle
	coin.add_child(shape)

	var visual = ColorRect.new()
	visual.name = "Visual"
	visual.size = Vector2(16, 16)
	visual.color = Color(1.0, 0.85, 0.0, 1.0)
	visual.position = Vector2(-8, -8)
	coin.add_child(visual)

	var script = load("res://scripts/coin.gd")
	coin.set_script(script)

	coin.body_entered.connect(_on_coin_body_entered.bind(coin))
	add_child(coin)
	coins_total += 1

func _on_coin_body_entered(body: Node, coin: Area2D):
	if body.is_in_group("player") and coin and is_instance_valid(coin):
		coin.queue_free()
		coins_got += 1
		score += 10
		_update_hud()
		if coins_got >= coins_total:
			_level_complete()

func _on_player_died():
	if is_dead or game_over:
		return
	is_dead = true
	lives -= 1
	_update_hud()
	if lives <= 0:
		game_over = true
		lbl_center.text = "GAME OVER\n[R] Restart  |  [M] Menu"
		lbl_center.visible = true
	else:
		lbl_center.text = "YOU DIED!\nRestarting..."
		lbl_center.visible = true
		await get_tree().create_timer(1.5).timeout
		_load_level(current_level)

func _on_coin_collected(value: int):
	score += value
	_update_hud()

func _level_complete():
	if level_complete:
		return
	level_complete = true
	score += 100 * current_level
	_update_hud()
	if current_level >= 3:
		lbl_center.text = "YOU WIN!\nFinal Score: " + str(score) + "\n[R] Play Again  |  [M] Menu"
	else:
		lbl_center.text = "LEVEL COMPLETE!  +" + str(100 * current_level) + " pts\nPress [N] for Next Level"
	lbl_center.visible = true

func _physics_process(delta: float):
	# Animate moving platforms
	for child in get_children():
		if child is AnimatableBody2D and child.has_meta("start_pos"):
			var start = child.get_meta("start_pos")
			var end = child.get_meta("end_pos")
			var spd = child.get_meta("speed")
			var dir = child.get_meta("direction")

			child.position.y += dir * spd * delta

			if child.position.y >= max(start.y, end.y):
				child.set_meta("direction", -1.0)
			elif child.position.y <= min(start.y, end.y):
				child.set_meta("direction", 1.0)

func _unhandled_input(event: InputEvent):
	if event is InputEventKey and event.pressed:
		match event.keycode:
			KEY_R:
				if is_dead or game_over or level_complete:
					if game_over:
						score = 0
						lives = 3
						current_level = 1
						game_over = false
					_load_level(current_level)
			KEY_N:
				if level_complete and current_level < 3:
					current_level += 1
					_load_level(current_level)
			KEY_M:
				get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
			KEY_ESCAPE:
				get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
