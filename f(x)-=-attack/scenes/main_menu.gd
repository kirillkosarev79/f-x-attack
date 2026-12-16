
extends Control

var empty = " "
var symbol_list = ["0","1","2","3","4","5","6","7","8","9","+","-","*","/","^"]


func rand_draw() -> void:
	for i in range(7):
		symbol_list.append(empty)
		symbol_list.append('x')

	var equ = ' '
	var a = ''

	while a != ' ':
		var av_list = symbol_list

		if equ == '' or equ[-1] in '-+*/^':
			av_list = ["0","1","2","3","4","5","6","7","8","9",'x','x','x','-','-']
		if equ[-1] == "x":
			av_list = ["+","-","*","/","^"]
	

		a = av_list.pick_random()
		equ += a

	print(equ)
	var new_rend = $Renderer.duplicate()
	new_rend.animation_speed = 500
	new_rend.col = Color(randf(), randf(), randf())
	add_child(new_rend)
	new_rend.current_function = equ
	new_rend.animated_draw(equ)
	new_rend.queue_redraw()

var a = 500
func _process(delta: float) -> void:
	a += 1
	if a >= 500:
		a = 0
		rand_draw()
