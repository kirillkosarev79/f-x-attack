extends Control
@onready var Renderer = get_node("../../Renderer")
var desciptions = {"constants":"[b]Constants forbidden[/b]\nf(x) has to depend on x"}
@export var active_rules = []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for i in range(len(active_rules)):
		var label = get_child(i)
		var rule = active_rules[i]
		if not rule:
			return
		label.visible = true
		label.text = desciptions[rule]
		if check_rule_respected(rule):
			var tween = create_tween()
			tween.tween_property(label,"modulate",Color(0.367, 0.598, 0.215, 1.0),0.5)
		else:
			var tween = create_tween()
			tween.tween_property(label,"modulate",Color(1.0, 1.0, 1.0, 1.0),0.5)
		
		
func check_rules_respected():
	for rule in active_rules:
		var input = get_node("../Container/Function1/LineEdit")
		if rule == "constants":
			var previous_result = null
			for i in range(50):
				var function_result = Renderer.test_function(input.text,i)
				if previous_result != null:
					if previous_result == function_result:
						return false
				previous_result = function_result
	return true
	
func check_rule_respected(rule: String):
	var input = get_node("../Container/Function1/LineEdit")

	if rule == "constants":
		var previous_result = 0.0
		var first_iteration = true

		for i in range(50):
			var function_result = Renderer.test_function(input.text, i)

			if not first_iteration:
				if previous_result == function_result:
					return false

			previous_result = function_result
			first_iteration = false

	return true
			
