extends Control
@onready var screen_label = $screen_label
@onready var func_label = $function_label
@onready var enemy_label = $enemy_label
@onready var rule_label = $rule_label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(30).timeout
	$'../tip'.visible = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func play_dialogue(lines):
	for line in lines.keys():
		var args = lines[line].split(" ", true)
		if args[0]=="screen":
			for i in line:
				await get_tree().create_timer(0.01).timeout
				display_screen_line(screen_label.text+i)
			await screen_label.get_node("Button").pressed
			screen_label.text = ""
			screen_label.visible = false
			if len(args)>1:
				if args[1]=="next_level":
					get_node("../../").next_level()
		elif args[0]=="input":
			for i in line:
				await get_tree().create_timer(0.01).timeout
				display_func_line(func_label.text+i)
			var line_edit = get_node("../Container/Function1/LineEdit")
			while line_edit.text != args[1]:
				await line_edit.text_changed
			func_label.text = ""
			func_label.visible = false
		elif args[0]=="kill":
			if line != ' ':
				for i in line:
					await get_tree().create_timer(0.01).timeout
					display_screen_line(screen_label.text+i)
			var previous_kills = get_node("../../EnemyManager").enemies_killed
			while get_node("../../EnemyManager").enemies_killed != int(args[1]):
				while get_node("../../EnemyManager").enemies_killed == previous_kills:
					await get_tree().process_frame
				previous_kills = get_node("../../EnemyManager").enemies_killed
			if args[-1] == "next":
				$"../../".next_pos()
			
			screen_label.text = ""
			screen_label.visible = false
		elif args[0]=="rules":
			for i in line:
				await get_tree().create_timer(0.01).timeout
				display_rule_line(rule_label.text+i)
			await rule_label.get_node("Button").pressed
			rule_label.text = ""
			rule_label.visible = false
func display_screen_line(line:String):
	screen_label.get_node("Button").visible = true
	screen_label.visible = true
	screen_label.text = line
func display_func_line(line:String):
	func_label.visible = true
	func_label.text = line
func display_enemy_line(line:String,enemy:Node):
	enemy_label.visible = true
	enemy_label.position = enemy.position-Vector2(50,0)
	enemy_label.text = line
func display_rule_line(line:String):
	rule_label.visible = true
	rule_label.text = line
