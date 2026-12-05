extends Control
@export var enemies_killed = 0
@onready var rules = get_node("UI/Rules")
var lines = {"Now let's introduce you to [color=green]rules[/color]":"screen",
"On the right side of the screen, there are gonna be [color=green]rules[/color] displayed":"rules",
"on this level, constant functions are forbidden":"rules",
"Try hitting the enemy with a non-constant function":"kill 1",
"Level complete! Continue to next level?":"screen next_level",
}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$EnemyManager.place_enemies()
	$"UI/Tips".play_dialogue(lines)
	rules.active_rules.append("constants")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func next_level():
	get_tree().change_scene_to_file("res://scenes/levels/level3.tscn")
