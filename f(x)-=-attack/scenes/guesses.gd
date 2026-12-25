extends Label
@onready var guess_set = $'../../Inf_mode_set/LimitedGu'
var a = 0
@onready var guesses_total = guess_set.get_child(1).value
@onready var guesses_left = guess_set.get_child(1).value
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


func onread():
	if not guess_set.button_pressed:
		$"../Container/ConfirmFunc".queue_free()
		self.queue_free()
	guesses_total = guess_set.get_child(1).value
	guesses_left = guess_set.get_child(1).value

func _process(delta: float) -> void:
	a += 1
	if a == 1:
		onread()
	text = 'Guesses left: '+ str(int(guesses_left))+'/'+str(int(guesses_total))
	if guesses_left == 0:
		await get_tree().create_timer(5).timeout
		$'../../'.finished()
	
