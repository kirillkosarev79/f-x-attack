extends Node2D
@onready var camera = get_node("../Camera2D")
@export var cell_size = 40
@onready var grid_width := 1920
@onready var grid_height := 1080
@onready var MathProcessor = get_node("../MathProcessor")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:

	queue_redraw()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
func _draw():
	var background = get_node("../Background")
	var bg_size: Vector2
	var bg_pos: Vector2

	if background is Sprite2D:
		bg_size = background.texture.get_size() * background.scale
		bg_pos = background.position - bg_size / 2.0
	elif background is ColorRect or background is NinePatchRect or background is TextureRect:
		bg_size = background.size
		bg_pos = background.position
	else:
		push_warning("Background node type not handled in _draw()")
		return

	var origin = MathProcessor.math_to_world(Vector2(0,0))


	var start_x = origin.x + floor((bg_pos.x - origin.x) / cell_size) * cell_size
	var start_y = origin.y + floor((bg_pos.y - origin.y) / cell_size) * cell_size

	var cells_x = int(ceil(bg_size.x / cell_size)) + 1
	var cells_y = int(ceil(bg_size.y / cell_size)) + 1


	for i in range(cells_x + 1):
		var x = start_x + i * cell_size
		if x < bg_pos.x or x > bg_pos.x + bg_size.x:
			continue
		draw_line(Vector2(x, bg_pos.y), Vector2(x, bg_pos.y + bg_size.y), Color(0.3, 0.3, 0.3), 1.0)


	for i in range(cells_y + 1):
		var y = start_y + i * cell_size
		if y < bg_pos.y or y > bg_pos.y + bg_size.y:
			continue
		draw_line(Vector2(bg_pos.x, y), Vector2(bg_pos.x + bg_size.x, y), Color(0.3, 0.3, 0.3), 1.0)


	draw_line(
		Vector2(bg_pos.x, origin.y),
		Vector2(bg_pos.x + bg_size.x, origin.y),
		Color(0.0, 0.0, 0.0, 1.0),
		3.0
	)
	draw_line(
		Vector2(origin.x, bg_pos.y),
		Vector2(origin.x, bg_pos.y + bg_size.y),
		Color(0.0, 0.0, 0.0, 1.0),
		3.0
	)
