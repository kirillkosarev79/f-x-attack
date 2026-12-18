
extends Control


func _ready() -> void:
	$Renderer.visible =false
	rand_draw()
func rand_draw() -> void:
	var equ = ''
	var type = randi_range(1,3)
	if type == 1:
		var x = randi_range(-5,5)
		
		var a = randi_range(-10,10)
		equ = (str(x)+'x+'+str(a))
	elif type == 2:
		var a = randi_range(-5,5)
		equ = (str(a)+'/x')
	else:
		var a = randi_range(-5,5)
		var b = randi_range(-5,5)
		var c = randi_range(-5,5)
		equ = (str(a)+'x^2+'+str(b)+'+'+str(c))
	
	print(equ)
	var new_rend = $Renderer.duplicate()
	new_rend.animation_speed = 500
	new_rend.col = Color(randf(), randf(), randf())
	add_child(new_rend)
	new_rend.visible = true
	new_rend.current_function = equ
	new_rend.animated_draw(equ)
	new_rend.queue_redraw()

var a = 500
func _process(delta: float) -> void:
	a += 1
	if a >= 300:
		a = 0
		rand_draw()
