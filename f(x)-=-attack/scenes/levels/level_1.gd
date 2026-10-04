extends Control
@export var enemies_killed = 0
var lines = {"Hi! Welcome to f(x) = attack":"screen",
"In this game you're gonna have to write mathematical functions":"screen",
"in order to beat enemies":"screen",
 "Let's try!":"screen",
"Make a function that will hit the enemy, for example [color=yellow]f(x) = 2[/color]":"input 2",
"Nicely done! Now try without help":"kill 4",
"Level complete! Continue to next level?":"screen next_level",
}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$EnemyManager.place_enemy_at($"EnemyManager/enemy",Vector2(3,2))
	$"UI/Tips".play_dialogue(lines)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func next_level():
	get_tree().change_scene_to_file("res://scenes/levels/level2.tscn")
