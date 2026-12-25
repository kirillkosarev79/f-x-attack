extends CheckBox


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if button_pressed:
		get_child(0).visible = true
		get_child(1).visible = true
			
	else:
		get_child(0).visible = false
		get_child(1).visible = false
		
