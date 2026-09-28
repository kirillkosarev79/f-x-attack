extends Control
var cell_size = 40
var origin: Vector2:
	get:
		return get_viewport_rect().size / 2.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cell_size = get_node("../Grid").cell_size
	get_node("../player").position = math_to_world(Vector2(3,2))
# Called every frame. 'delta' is the elapsed time since the previous frame.


func _process(delta: float) -> void:
	pass
	
	
func math_to_world(pos:Vector2):
	
	return Vector2(
		pos.x * cell_size + origin.x,
		pos.y * -cell_size + origin.y
	)
func world_to_math(pos: Vector2) -> Vector2:
	return Vector2(
		(pos.x - origin.x) / cell_size,
		-(pos.y - origin.y) / cell_size
	)
