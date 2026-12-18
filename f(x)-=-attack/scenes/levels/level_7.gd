extends Control
@onready var rules = get_node("UI/Rules")
@onready var total_enemies = 3
var lines = {"":"kill 3",
"Level complete! Continue to next level?":"screen next_level",
}
# Called when the node enters the scene tree for the first time
func _ready() -> void:
	$AllyManager.create_allies()
	$EnemyManager.enemy_amount = 3
	await get_tree().process_frame
	$EnemyManager.place_enemy_at($EnemyManager.get_child(0),Vector2(0,0))
	$EnemyManager.place_enemy_at($EnemyManager.get_child(1),Vector2(-1,-1))
	$EnemyManager.place_enemy_at($EnemyManager.get_child(2),Vector2(2,8))
	$"UI/Tips".play_dialogue(lines)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func next_level():
	get_tree().change_scene_to_file("res://scenes/levels/level8.tscn")
	
