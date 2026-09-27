extends Control
@onready var MathProcessor = get_node("../MathProcessor")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	queue_redraw()
func _draw() -> void:
	draw_function(get_node("../UI/Container/Function1/LineEdit").text)

func clear_function(function):
	var final_function = ""
	for i in function:
		if i.is_valid_int():
			final_function+=str(i)
		elif i == "+":
			final_function+=str(i)
		elif i == "-":
			final_function+=str(i)
		elif i == "*":
			final_function+=str(i)
		elif i == "/":
			final_function+=str(i)
		elif i == "(" or i == ")":
			final_function+=str(i)
		elif i == "x":
			final_function+=str(i)
	return final_function
			
func translate_function(function):
	var final_function = []
	var last_symbol = null
	for i in function:
		if i.is_valid_int() and last_symbol.is_valid_int():
			final_function[-1] += i
		else:
			final_function.append(i)
		last_symbol = i
	for i in range(len(final_function)):
		if final_function[i].is_valid_int():final_function[i] = str(final_function[i])
		

func test_function(function: String, x_value: float) -> float:
	var expression = function.replace(" ", "")
	
	# Convert ^ to ** for exponentiation
	expression = expression.replace("^", "**")
	
	# Add * for implicit multiplication:
	# 2x -> 2*x
	# 2(x+1) -> 2*(x+1)
	# x(x+1) -> x*(x+1)
	var converted := ""
	
	for i in range(expression.length()):
		var current = expression[i]
		
		if i > 0:
			var previous = expression[i - 1]
			
			# Number followed by x: 2x -> 2*x
			if (previous.is_valid_int() or previous == ".") and current == "x":
				converted += "*"
			
			# x followed by number: x2 -> x*2
			elif previous == "x" and (current.is_valid_int() or current == "."):
				converted += "*"
			
			# Number/x followed by (: 2( -> 2*(
			elif current == "(" and (
				previous.is_valid_int()
				or previous == "."
				or previous == "x"
				or previous == ")"
			):
				converted += "*"
			
			# ) followed by number/x: )2 -> )*2
			elif previous == ")" and (
				current.is_valid_int()
				or current == "."
				or current == "x"
			):
				converted += "*"
		
		converted += current
	
	expression = converted
	
	# Evaluate the expression
	var expr = Expression.new()
	var error = expr.parse(expression, ["x"])
	
	if error != OK:
		return 0.0
	
	var result = expr.execute([x_value])
	
	if expr.has_execute_failed():
		return 0.0
	
	return float(result)




	return result
		

func draw_function(function):
	var points = PackedVector2Array()
	var expression = clear_function(function)

	# More samples = smoother curve
	var step = 0.05

	for i in range(-400, 401):
		var x = i * step
		var y = test_function(expression, x)

		# Ignore invalid values
		if is_nan(y) or is_inf(y):
			# Break the line at discontinuities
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

	# Draw remaining points
	if points.size() >= 2:
		draw_polyline(
			points,
			Color(0.0, 0.497, 0.24, 1.0),
			3.0,
			true
		)
