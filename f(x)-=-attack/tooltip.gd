extends Label
@onready var MathProcessor = get_node("../MathProcessor")
var OFFSET := Vector2(10, 10)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var mouse_pos = get_viewport().get_canvas_transform().affine_inverse() * get_viewport().get_mouse_position()
	global_position = mouse_pos + OFFSET
	var pos = MathProcessor.world_to_math(mouse_pos)
	self.text = ("("+str(int(round(pos.x)))+","+str(int(round(pos.y)))+")")
