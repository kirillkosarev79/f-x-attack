extends Button
@onready var guess_set = $'../../../../Inf_mode_set/LimitedGu'
@onready var counter = $"../../Guesses"
@onready var renderer = $"../../../Renderer"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func pressed():
	counter.guesses_left -= 1
	for i in get_node("../../../EnemyManager").get_children():
		i.function = renderer.new_function
	for i in get_node("../../../AllyManager").get_children():
		i.function = renderer.new_function
	renderer.current_function = renderer.new_function
	renderer.animated_draw(renderer.current_function)
