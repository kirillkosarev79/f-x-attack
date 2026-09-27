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
	var viewport_size = get_viewport_rect().size
	var zoom = camera.zoom

	var center = viewport_size / 2.0
	var visible_size = viewport_size / zoom

	var cell_size = 40.0


	var cells_x = int(ceil(visible_size.x / cell_size)) + 2
	var cells_y = int(ceil(visible_size.y / cell_size)) + 2


	for i in range(-cells_x, cells_x + 1):
		var x = center.x + i * cell_size

		draw_line(
			Vector2(x, 0),
			Vector2(x, viewport_size.y),
			Color(0.3, 0.3, 0.3),
			1.0
		)


	for i in range(-cells_y, cells_y + 1):
		var y = center.y + i * cell_size

		draw_line(
			Vector2(0, y),
			Vector2(viewport_size.x, y),
			Color(0.3, 0.3, 0.3),
			1.0
		)


	draw_line(
		Vector2(0, center.y),
		Vector2(viewport_size.x, center.y),
		Color(0.0, 0.0, 0.0, 1.0),
		3.0
	)


	draw_line(
		Vector2(center.x, 0),
		Vector2(center.x, viewport_size.y),
		Color(0.0, 0.0, 0.0, 1.0),
		3.0
	)
