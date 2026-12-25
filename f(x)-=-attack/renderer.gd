
extends Node2D

@onready var MathProcessor = get_node("../MathProcessor")

@export var current_function := ""
@export var new_function := ""
var animation_points := PackedVector2Array()
var animation_progress := 0.0
var animation_speed := 100000.0

var animation_active := false
var animation_mode := false

var col = Color(0.142, 0.468, 0.0, 1.0)

var compiled_expression := Expression.new()
var expression_valid := false
var expression_inputs := [0.0]

var generation_active := false
var generation_index := 0

var generation_start := -25600 * 5
var generation_end := 25600 * 5

var generation_step := 0.0005
var points_per_frame := 4096


func _ready() -> void:
	if User_Settings.render_precision == "Minimum":
		generation_step = 0.1
		generation_start = -25600*5/5000
		generation_end = 25600*5/5000
	elif User_Settings.render_precision == "Average":
		generation_step = 0.05
		generation_start = -256*5
		generation_end = 256*5
	elif User_Settings.render_precision == "Maximum":
		generation_step = 0.0005
		generation_start = -25600*5
		generation_end = 25600*5


func _process(delta: float) -> void:
	var line_edit = get_node_or_null("../UI/Container/Function1/LineEdit")

	if line_edit:
		new_function = line_edit.text
		if get_node_or_null("../Inf_mode_set/LimitedGu"):
			if not $"../Inf_mode_set/LimitedGu".button_pressed and new_function != current_function:
				current_function = new_function
				animated_draw(current_function)
				await get_tree().create_timer(3).timeout
				$"../EnemyManager".check_touch()
		elif new_function != current_function:
			current_function = new_function
			animated_draw(current_function)
			await get_tree().create_timer(3).timeout
			$"../EnemyManager".check_touch()

	if generation_active:
		generate_points()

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

func prepare_expression(function: String) -> String:
	var expression := function.replace(" ", "")
	expression = expression.replace("^", "**")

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

	return converted


func compile_function(function: String) -> void:
	var converted = prepare_expression(function)

	expression_valid = false

	var error = compiled_expression.parse(converted, ["x"])

	if error == OK:
		expression_valid = true


func evaluate_function(x_value: float) -> float:
	if not expression_valid:
		return NAN

	expression_inputs[0] = x_value

	var result = compiled_expression.execute(expression_inputs)

	if compiled_expression.has_execute_failed():
		return NAN

	return float(result)


func test_function(function: String, x_value: float) -> float:
	compile_function(function)
	return evaluate_function(x_value)


func draw_function(function):
	var points := PackedVector2Array()
	var expression = clear_function(function)

	compile_function(expression)

	if not expression_valid:
		return

	var step = 0.05

	for i in range(-400 * 5, 401 * 5):
		var x = i * step
		var y = evaluate_function(x)

		if is_nan(y) or is_inf(y):
			if points.size() >= 2:
				draw_polyline(
					points,
					Color(0.0, 0.497, 0.24, 1.0),
					3.0,
					true
				)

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
	animation_active = false

	generation_index = generation_start
	generation_active = true

	compile_function(clear_function(function))

	if not expression_valid:
		generation_active = false
		queue_redraw()
		return

	queue_redraw()


func generate_points() -> void:
	if not generation_active:
		return

	var generated := 0

	while generated < points_per_frame and generation_index <= generation_end:
		var x = generation_index * generation_step
		var y = evaluate_function(x)

		if is_nan(y) or is_inf(y):
			animation_points.append(Vector2(INF, INF))
		else:
			var world_point = MathProcessor.math_to_world(Vector2(x, y))
			animation_points.append(world_point)

		generation_index += 1
		generated += 1

	if generation_index > generation_end:
		generation_active = false
		animation_active = true
		animation_progress = 0.0

	queue_redraw()


func animated_draw_display() -> void:
	var visible_count = min(
		int(animation_progress),
		animation_points.size()
	)

	if visible_count < 2:
		return

	var segment := PackedVector2Array()

	for i in range(visible_count):
		var point = animation_points[i]

		if is_inf(point.x) or is_inf(point.y):
			if segment.size() >= 2:
				draw_polyline(
					segment,
					col,
					3.0,
					true
				)

			segment.clear()
		else:
			segment.append(point)

	if segment.size() >= 2:
		draw_polyline(
			segment,
			col,
			3.0,
			true
		)
