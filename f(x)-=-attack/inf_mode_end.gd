extends Control
@export var const_completed = 0
@export var linear_completed = 0
@export var quadratic_completed = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
func result():
	await get_tree().process_frame
	visible=true
	$'ColorRect/Constants/Label'.text = str(const_completed*10)
	$'ColorRect/Linears/Label'.text = str(linear_completed*50)
	$'ColorRect/Quadratic/Label'.text = str(quadratic_completed*100)
	$'ColorRect/Total/Label'.text = str(const_completed*10+linear_completed*50+linear_completed*100)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
