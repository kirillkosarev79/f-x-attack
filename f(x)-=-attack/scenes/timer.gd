extends Timer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if get_node_or_null("Label"):
		$Label.text = "Time left:\n"+str(ceil(time_left * 10.0) / 10.0)
	
