extends Sprite2D
@onready var FunctionInput = get_node("../../UI/Container/Function1/LineEdit")
@onready var Renderer = get_node("../../Renderer")
@onready var MathProcessor = get_node("../../MathProcessor")
@export var function = ''
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func is_touching_function() -> bool:
	if get_node_or_null("../../Inf_mode_set/LimitedGu"):
		if not $"../../Inf_mode_set/LimitedGu".button_pressed:
			function  = FunctionInput.text
	else:function  = FunctionInput.text


	if function.is_empty():
		return false
		

	var expression = Renderer.clear_function(function)

	var step := 0.05

	for i in range(-400, 401):
		var x := i * step
		var y = Renderer.test_function(expression, x)
		if Vector2(x,y)== MathProcessor.world_to_math(self.position):
			return true
	return false
