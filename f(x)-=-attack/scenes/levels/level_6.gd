extends Control
@onready var rules = get_node("UI/Rules")
@onready var total_enemies = 1
var lines = {"":"kill 1",
"Level complete! Continue to next level?":"screen next_level",
}
# Called when the node enters the scene tree for the first time
func _ready() -> void:
	$AllyManager.ally_amount = 8
	$AllyManager.create_allies()
	$EnemyManager.enemy_amount = 1
	await get_tree().process_frame
	for i in $EnemyManager.get_children():
		$EnemyManager.place_enemy_at(i,Vector2(-3,-7))
	
	$AllyManager.place_ally_at($"AllyManager/".get_child(0), Vector2(-4,-6))
	$AllyManager.place_ally_at($"AllyManager/".get_child(1), Vector2(-4,-7))
	$AllyManager.place_ally_at($"AllyManager/".get_child(2), Vector2(-4,-8))
	$AllyManager.place_ally_at($"AllyManager/".get_child(3), Vector2(-3,-6))
	$AllyManager.place_ally_at($"AllyManager/".get_child(4), Vector2(-3,-8))
	$AllyManager.place_ally_at($"AllyManager/".get_child(5), Vector2(-2,-6))
	$AllyManager.place_ally_at($"AllyManager/".get_child(6), Vector2(-2,-7))
	$AllyManager.place_ally_at($"AllyManager/".get_child(7), Vector2(-2,-8))
	$"UI/Tips".play_dialogue(lines)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func next_level():
	get_tree().change_scene_to_file("res://scenes/levels/level7.tscn")
	
