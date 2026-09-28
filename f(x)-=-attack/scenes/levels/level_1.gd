extends Control
@export var enemies_killed = 0
var lines = {"Hi! Welcome to f(x) = attack":"screen",
"In this game you're gonna have to write mathematical functions":"screen",
"in order to beat enemies":"screen",
 "Let's try!":"screen",
"Make a constant of [color=yellow]2[/color]":"input 2",
"Nicely done! Now try without help":"kill 4"}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"UI/Tips".play_dialogue(lines)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
