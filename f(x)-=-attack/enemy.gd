extends Sprite2D

@onready var MathProcessor = get_node("../../MathProcessor")
@onready var FunctionInput = get_node("../../UI/Container/Function1/LineEdit")
@onready var Renderer = get_node("../../Renderer")
@onready var rules = get_node("../../UI/Rules")
@export var function = ""
@export var alive = true

var was_touching := false

func _process(delta: float) -> void:
	pass
		
		
func new_position():
	position = MathProcessor.math_to_world(Vector2(randi_range(-20,20),randi_range(-20,20)))
	modulate = Color.WHITE

func is_touching_function() -> bool:
	if not rules.check_rules_respected():
		return false
	if get_node_or_null("../../Inf_mode_set/LimitedGu"):
		if not $"../../Inf_mode_set/LimitedGu".button_pressed:
			function  = FunctionInput.text
	else:function  = FunctionInput.text


	if function.is_empty():
		return false

	var expression = Renderer.clear_function(function)

	var step := 0.05


	var y = Renderer.test_function(expression, MathProcessor.world_to_math(self.position).x)
	if y == MathProcessor.world_to_math(self.position).y:
		return true
	
	return false
