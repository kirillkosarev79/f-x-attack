extends Node2D
@onready var MathProcessor = get_node("../MathProcessor")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	queue_redraw()
func _draw() -> void:
	draw_function(get_node("../UI/Container/Function1/LineEdit").text)

func clear_function(function: String) -> String:
	var final_function := ""
	var i := 0
	while i < function.length():
		if function.substr(i, 3) == "cos":
			final_function += "cos"
			i += 3
			continue
		elif function.substr(i, 3) == "sin":
			final_function += "sin"
			i += 3
			continue
		elif function.substr(i, 3) == "tan":
			final_function += "tan"
			i += 3
			continue
		var current := function[i]
		if (
			current.is_valid_int()
			or current == "+"
			or current == "-"
			or current == "*"
			or current == "/"
			or current == "("
			or current == ")"
			or current == "x"
			or current == "^"
			or current == "."
		):
			final_function += current
		i += 1
	return final_function
			

func test_function(function: String, x_value: float) -> float:
	var expression := function.replace(" ", "")
	expression = expression.replace("^", "**")

	# Replace cos(x) with its calculated value.
	expression = expression.replace("cos(x)", str(cos(x_value)))
	expression = expression.replace("sin(x)", str(sin(x_value)))
	expression = expression.replace("tan(x)", str(tan(x_value)))

	var converted := ""

	for i in range(expression.length()):
		var current := expression[i]

		if i > 0:
			var previous := expression[i - 1]

			if (previous.is_valid_int() or previous == ".") and current == "x":
				converted += "*"

			elif previous == "x" and (current.is_valid_int() or current == "."):
				converted += "*"

			elif current == "(" and (
				previous.is_valid_int()
				or previous == "."
				or previous == "x"
				or previous == ")"
			):
				converted += "*"

			elif previous == ")" and (
				current.is_valid_int()
				or current == "."
				or current == "x"
			):
				converted += "*"

		converted += current

	var expr := Expression.new()
	var error := expr.parse(converted, ["x"])

	if error != OK:
		return 0.0

	var result = expr.execute([x_value])

	if expr.has_execute_failed():
		return 0.0

	return float(result)
		

func draw_function(function):
	var points = PackedVector2Array()
	var expression = clear_function(function)

	var step = 0.05

	for i in range(-400*5, 401*5):
		var x = i * step
		var y = test_function(expression, x)

		if is_nan(y) or is_inf(y):
			points.clear()
			continue

		var world_point = MathProcessor.math_to_world(Vector2(x, y))
		points.append(world_point)


	if points.size() >= 2:
		draw_polyline(
			points,
			Color(0.0, 0.497, 0.24, 1.0),
			3.0,
			true
		)
