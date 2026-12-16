
extends Node2D

@onready var MathProcessor = get_node("../MathProcessor")

var current_function := ""

var animation_points := PackedVector2Array()
var animation_progress := 0.0
var animation_speed := 1500.0

var animation_active := false
var animation_mode := false
var col = Color(0.142, 0.468, 0.0, 1.0)

func _ready() -> void:
	pass


func _process(delta: float) -> void:
	if get_node_or_null("../UI/Container/Function1/LineEdit"):
		var new_function = get_node("../UI/Container/Function1/LineEdit").text

		if new_function != current_function:
			current_function = new_function
			animated_draw(current_function)

	if animation_active:
		animation_progress += animation_speed * delta

		if animation_progress >= animation_points.size():
			animation_progress = animation_points.size()
			animation_active = false

		queue_redraw()


func _draw() -> void:
	if animation_mode:
		animated_draw_display()
	else:
		draw_function(current_function)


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


func animated_draw(function: String) -> void:
	current_function = function

	animation_points.clear()
	animation_progress = 0.0

	animation_mode = true
	animation_active = true

	var expression = clear_function(function)
	var step = 0.05

	for i in range(-400*5, 401*5):
		var x = i * step
		var y = test_function(expression, x)

		if is_nan(y) or is_inf(y):
			animation_points.append(Vector2(INF, INF))
			continue

		var world_point = MathProcessor.math_to_world(Vector2(x, y))
		animation_points.append(world_point)

	queue_redraw()


func animated_draw_display() -> void:
	var points = PackedVector2Array()

	for i in range(min(int(animation_progress), animation_points.size())):
		var point = animation_points[i]

		if is_inf(point.x) or is_inf(point.y):
			if points.size() >= 2:
				draw_polyline(
					points,
					Color(0.0, 0.497, 0.24, 1.0),
					3.0,
					true
				)

			points.clear()
		else:
			points.append(point)

	if points.size() >= 2:
		draw_polyline(
			points,
			col,
			3.0,
			true
		)
