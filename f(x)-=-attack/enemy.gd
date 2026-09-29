extends Sprite2D

@onready var MathProcessor = get_node("../MathProcessor")
@onready var FunctionInput = get_node("../UI/Container/Function1/LineEdit")
@onready var Renderer = get_node("../Renderer")
@onready var rules = get_node("../UI/Rules")
@export var alive = true

var was_touching := false

func _process(delta: float) -> void:
	var touching := is_touching_function()

	if touching and not was_touching:
		new_position()

	was_touching = touching
		
		
func new_position():
	modulate = Color(0.737, 0.0, 0.107, 1.0)
	get_parent().enemies_killed += 1
	await get_tree().create_timer(1).timeout
	position = MathProcessor.math_to_world(Vector2(randi_range(-20,20),randi_range(-20,20)))
	modulate = Color.WHITE

func is_touching_function() -> bool:
	if not rules.check_rules_respected():
		return false
	var function: String = FunctionInput.text


	if function.is_empty():
		return false

	var expression = Renderer.clear_function(function)

	var step := 0.05
	var sprite_rect := get_rect()

	for i in range(-400, 401):
		var x := i * step
		var y = Renderer.test_function(expression, x)

		if is_nan(y) or is_inf(y):
			continue

		var world_point: Vector2 = MathProcessor.math_to_world(
			Vector2(x, y)
		)

		var local_point: Vector2 = to_local(world_point)

		if sprite_rect.has_point(local_point):
			return true

	return false
