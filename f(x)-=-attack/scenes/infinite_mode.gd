extends Control
@onready var rules = get_node("UI/Rules")
var func_settings = []
var rule_settings = []

var current_func = ''
var scores = {'const':0,'lin':0,'quad':0}
# Called when the node enters the scene tree for the first time
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func next_level():
	get_tree().change_scene_to_file("res://scenes/levels/level5.tscn")
	
	
	
func const_placement():
	current_func = 'const'
	$EnemyManager.enemy_amount=randi_range(1,3)
	$EnemyManager.create_enemies()
	var y = randi_range(-20,20)
	for i in $EnemyManager.get_children():
		$EnemyManager.place_enemy_at(i,Vector2(randi_range(-20,20),y))

func linear_placement():
	current_func = 'lin'
	$EnemyManager.enemy_amount=randi_range(1,3)
	$EnemyManager.create_enemies()
	var a = randi_range(-10,10)
	var coeff = randi_range(-5,5)
	if $EnemyManager.enemy_amount == 1:
		$EnemyManager.place_enemy_at($EnemyManager/enemy,Vector2(a, coeff))
		$AllyManager.ally_amount = 1
		$AllyManager.create_allies()
		$AllyManager.place_ally_at($AllyManager.get_child(0), Vector2(a+randi_range(-3,5), coeff))
	else:
		for i in $EnemyManager.get_children():
			var x = randi_range(-5,5)
			$EnemyManager.place_enemy_at(i,Vector2(x,x*coeff+a))

func quadratic_placement():
	current_func = 'quad'
	$EnemyManager.enemy_amount = 3
	$EnemyManager.create_enemies()
	var a = randi_range(-2,2)
	var b = randi_range(-2,2)
	var c = randi_range(-5,5)
	for i in $EnemyManager.get_children():
		var x = randi_range(-5,5)
		$EnemyManager.place_enemy_at(i,Vector2(x,a*pow(x,2)+b*x+c))

func next_inf_lvl():
	$AllyManager.ally_amount = 0
	$AllyManager.create_allies()
	if current_func:
		scores[current_func]+=1
	if $'Inf_mode_set/Time'.button_pressed:
		$"UI/Timer/Label".visible = true
		$'UI/Timer'.start()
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
	if $'Inf_mode_set/Time'.button_pressed:
		$'UI/Timer'.wait_time = $'Inf_mode_set/Time/Time'.value
		$"UI/Timer/Label".visible = true
		$'UI/Timer'.start()
	else:
		$"UI/Timer/Label".queue_free()
	process_mode = Node.PROCESS_MODE_INHERIT
	for i in $"Inf_mode_set/Functions".get_children():
		if i.button_pressed:
			func_settings.append(i.name)
	ScoreManager.active_functions = func_settings
			
	next_inf_lvl()
	if $'Inf_mode_set/Time'.button_pressed:
		$'UI/Timer'.start($'Inf_mode_set/Time/Time'.value)
	
func finished():
	
	$Inf_Mode_end.const_completed = scores['const']
	$Inf_Mode_end.linear_completed = scores['lin']
	$Inf_Mode_end.quadratic_completed = scores['quad']
	$Inf_Mode_end.result()
