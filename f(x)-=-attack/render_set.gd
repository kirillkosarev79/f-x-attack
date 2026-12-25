extends Label
var setting = User_Settings.render_precision

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if setting == "Minimum":
		$VSlider.value = 1
	elif setting == "Average":
		$VSlider.value = 2
	elif setting == "Maximum":
		$VSlider.value = 3


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var num_set = int($VSlider.value)
	if num_set == 1:
		setting = "Minimum"
	elif num_set == 2:
		setting = "Average"
	elif num_set == 3:
		setting = "Maximum"
	$Current_setting.text = setting
