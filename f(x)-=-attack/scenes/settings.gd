extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _apply():
	User_Settings.render_precision = $"Performance/Render".setting
func _leave():
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
func _apply_leave():
	_apply()
	_leave()
