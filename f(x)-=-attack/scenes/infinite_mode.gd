extends Control
@onready var rules = get_node("UI/Rules")
var func_settings = []
var rule_settings = []
var score = -1
# Called when the node enters the scene tree for the first time
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func next_level():
	get_tree().change_scene_to_file("res://scenes/levels/level5.tscn")
	
	
	
func const_placement():
	$EnemyManager.enemy_amount=randi_range(1,3)
	$EnemyManager.create_enemies()
	var y = randi_range(-20,20)
	for i in $EnemyManager.get_children():
		$EnemyManager.place_enemy_at(i,Vector2(randi_range(-20,20),y))

func linear_placement():
	$EnemyManager.enemy_amount=randi_range(2,3)
	$EnemyManager.create_enemies()
	var a = randi_range(-10,10)
	var coeff = randi_range(-5,5)
	for i in $EnemyManager.get_children():
		var x = randi_range(-5,5)
		$EnemyManager.place_enemy_at(i,Vector2(x,x*coeff+a))

func quadratic_placement():
	$EnemyManager.enemy_amount = 3
	$EnemyManager.create_enemies()
	var a = randi_range(-2,2)
	var b = randi_range(-2,2)
	var c = randi_range(-5,5)
	for i in $EnemyManager.get_children():
		var x = randi_range(-5,5)
		$EnemyManager.place_enemy_at(i,Vector2(x,a*pow(x,2)+b*x+c))

func next_inf_lvl():
	score += 1
	$"UI/Score".text = "Score:"+str(score)
	var current_func_type = func_settings.pick_random()
	rules.active_rules = []
	rules.active_rules.append(rule_settings.pick_random())
	for i in rules.active_rules:
		if i == "constants" and current_func_type == "Constants":
			rules.active_rules.erase(i)
	if current_func_type == "Constants":
		const_placement()
	elif current_func_type == "Linear":
		linear_placement()
	elif current_func_type == "Quadratic":
		quadratic_placement()
	
func start_pressed():
	$Inf_mode_set.visible = false
	process_mode = Node.PROCESS_MODE_INHERIT
	
	for i in $"Inf_mode_set/Functions".get_children():
		if i.button_pressed:
			func_settings.append(i.name)
			
	next_inf_lvl()
