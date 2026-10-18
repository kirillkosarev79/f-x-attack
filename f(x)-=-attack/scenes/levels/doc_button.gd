extends Button
@onready var doc = get_node("../../Documentation")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _pressed():
	doc.visible=true
	get_node("../").visible = false
	await get_tree().process_frame
	get_node("../../Camera2D").reset()
