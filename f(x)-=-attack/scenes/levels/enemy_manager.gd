extends Control
@export var enemy_amount = 1
@export var enemies_killed = 0
@onready var MathProcessor = get_node("../MathProcessor")
var already_touched = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().process_frame
	for i in range(enemy_amount):
		if i == 0:
			continue
		var new_enemy =$enemy.duplicate()
		add_child(new_enemy)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if not $"../AllyManager".are_allies_touched() and are_enemies_touched() and not already_touched :
		already_touched = true
		death_animation()
		await get_tree().create_timer(2).timeout
		stop_death_animation()
		if not get_node_or_null("../Inf_mode_set"):
			place_enemies()
		else:
			get_parent().next_inf_lvl()
		already_touched = false
		enemies_killed += get_child_count()
	
	
func place_enemy_at(enemy,coords:Vector2):
	enemy.position = MathProcessor.math_to_world(coords)

func place_enemies():
	for i in get_children():
		i.new_position()
		
func are_enemies_touched():
	for i in get_children():
		if not i.is_touching_function():
			return false
	return true
	
func death_animation():
	for i in get_children():
		i.modulate = Color(0.856, 0.038, 0.124, 1.0)
		
func stop_death_animation():
	for i in get_children():
		i.modulate = Color(1.0, 1.0, 1.0, 1.0)
		
func create_enemies():
	for i in get_children():
		if not i.name == "enemy":
			i.queue_free()
	for i in range(enemy_amount):
		if i == 0:
			continue
		var new_enemy =$enemy.duplicate()
		add_child(new_enemy)
