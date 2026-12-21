extends Control
@onready var rules = get_node("UI/Rules")
@onready var total_enemies = 4
var lines = {"":"kill 2 next",
" ": 'kill 4',
"Level complete! Continue to next level?":"screen next_level",
}
var cur_pos = 1
# Called when the node enters the scene tree for the first time
func _ready() -> void:
	$AllyManager.ally_amount = 1
	$AllyManager.create_allies()
	$EnemyManager.enemy_amount = 2
	await get_tree().process_frame
	$EnemyManager.place_enemy_at($EnemyManager.get_child(0),Vector2(-3,2))
	$EnemyManager.place_enemy_at($EnemyManager.get_child(1),Vector2(5,2))
	$AllyManager.place_ally_at($AllyManager.get_child(0),Vector2(2,2))
	$"UI/Tips".play_dialogue(lines)



func next_pos():
	cur_pos += 1
	if cur_pos == 2:
		$EnemyManager.place_enemy_at($EnemyManager.get_child(0),Vector2(1,1))
		$EnemyManager.place_enemy_at($EnemyManager.get_child(1),Vector2(-1,-1))
		$AllyManager.place_ally_at($AllyManager.get_child(0),Vector2(0,0))
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func next_level():
	get_tree().change_scene_to_file("res://scenes/levels/level9.tscn")
	
