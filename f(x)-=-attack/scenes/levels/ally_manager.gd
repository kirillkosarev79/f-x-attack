extends Control
@export var ally_amount = 0
@onready var MathProcessor = get_node("../MathProcessor")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	create_allies()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func place_ally_at(ally,coords:Vector2):
	ally.position = MathProcessor.math_to_world(coords)
	ally.visible=true
func are_allies_touched():
	for i in get_children():
		if i.is_touching_function() and i.visible:
			return true
	return false
	
func create_allies():
	for i in get_children():
		if not i.name == "ally":
			i.queue_free()
		else:
			i.visible=false
	for i in range(ally_amount):
		if i == 0:
			continue
		var new_ally =$ally.duplicate()
		add_child(new_ally)
