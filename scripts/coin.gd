extends Area2D

var time: float = 0.0
var base_y: float = 0.0

func _ready():
	base_y = position.y

func _process(delta: float):
	time += delta
	position.y = base_y + sin(time * 3.0) * 5.0

	var visual = get_node_or_null("Visual")
	if visual:
		visual.color = Color(1.0, 0.85 + sin(time * 5.0) * 0.1, 0.0)
