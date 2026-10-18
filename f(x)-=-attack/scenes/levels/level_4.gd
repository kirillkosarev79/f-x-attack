extends Control
@onready var rules = get_node("UI/Rules")
var lines = {"Try killing these enemies using a [color=green]parabola[/color]":"kill 2",
"Level complete! Continue to next level?":"screen next_level",
}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rules.active_rules.append("constants")
	$EnemyManager.enemy_amount = 2
	await get_tree().process_frame
	for i in $EnemyManager.get_children():
		$EnemyManager.place_enemy_at(i,Vector2(-5+i.get_index()*10,6))
	$"UI/Tips".play_dialogue(lines)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func next_level():
	get_tree().change_scene_to_file("res://scenes/levels/level5.tscn")
	
