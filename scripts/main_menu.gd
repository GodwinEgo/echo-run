extends Node2D

func _ready():
	var canvas = CanvasLayer.new()
	add_child(canvas)

	var bg = ColorRect.new()
	bg.color = Color(0.04, 0.07, 0.15, 1.0)
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	canvas.add_child(bg)

	# Stars (decorative dots)
	for i in range(80):
		var star = ColorRect.new()
		star.color = Color(1, 1, 1, randf_range(0.3, 1.0))
		star.size = Vector2(randf_range(1, 3), randf_range(1, 3))
		star.position = Vector2(randf_range(0, 1280), randf_range(0, 720))
		canvas.add_child(star)

	var center = CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	canvas.add_child(center)

	var vbox = VBoxContainer.new()
	vbox.custom_minimum_size = Vector2(320, 0)
	vbox.add_theme_constant_override("separation", 16)
	center.add_child(vbox)

	var title = Label.new()
	title.text = "ECHO RUN"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 64)
	title.add_theme_color_override("font_color", Color(0.29, 0.62, 1.0))
	vbox.add_child(title)

	var subtitle = Label.new()
	subtitle.text = "A 2D Platformer"
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_font_size_override("font_size", 20)
	subtitle.add_theme_color_override("font_color", Color(0.7, 0.8, 1.0))
	vbox.add_child(subtitle)

	var gap = Control.new()
	gap.custom_minimum_size = Vector2(0, 30)
	vbox.add_child(gap)

	var play_btn = Button.new()
	play_btn.text = "PLAY"
	play_btn.custom_minimum_size = Vector2(240, 52)
	play_btn.add_theme_font_size_override("font_size", 22)
	play_btn.pressed.connect(_on_play_pressed)
	vbox.add_child(play_btn)

	var gap2 = Control.new()
	gap2.custom_minimum_size = Vector2(0, 8)
	vbox.add_child(gap2)

	var quit_btn = Button.new()
	quit_btn.text = "QUIT"
	quit_btn.custom_minimum_size = Vector2(240, 44)
	quit_btn.add_theme_font_size_override("font_size", 18)
	quit_btn.pressed.connect(_on_quit_pressed)
	vbox.add_child(quit_btn)

	var instructions = Label.new()
	instructions.text = "Arrow Keys / WASD to move  |  SPACE to jump  |  SHIFT to dash"
	instructions.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	instructions.add_theme_font_size_override("font_size", 14)
	instructions.add_theme_color_override("font_color", Color(0.5, 0.6, 0.8))

	var bottom = CanvasLayer.new()
	add_child(bottom)
	bottom.layer = 2
	instructions.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	instructions.offset_bottom = -20
	instructions.offset_top = -50
	bottom.add_child(instructions)

func _on_play_pressed():
	get_tree().change_scene_to_file("res://scenes/game.tscn")

func _on_quit_pressed():
	get_tree().quit()
