extends Camera2D

@export var zoom_speed := 1.2
@export var min_zoom := 0.5
@export var max_zoom := 30.0
@export var max_x := 1920*1.5
@export var min_x := -600
@export var max_y := 1080*2
@export var min_y := -1080
var start_zoom = self.zoom
var start_pos = self.global_position

func _process(delta):
	
	
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		move_camera()


func _unhandled_input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			zoom_at_mouse(zoom_speed)

		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			zoom_at_mouse(1/zoom_speed)
	

func zoom_at_mouse(factor):
	var mouse_pos = get_viewport().get_mouse_position()
	var mouse_world_bef = get_global_mouse_position()
	
	var new_zoom = zoom*factor
	new_zoom.x = clamp(new_zoom.x, min_zoom, max_zoom)
	new_zoom.y = clamp(new_zoom.y, min_zoom, max_zoom)
	zoom = new_zoom
	
	var mouse_world_aft = get_global_mouse_position()
	
	global_position = mouse_world_bef - mouse_world_aft
	
func move_camera():
	var mouse_world_bef = get_global_mouse_position()

	await get_tree().process_frame

	var mouse_world_aft = get_global_mouse_position()
	var movement = mouse_world_bef - mouse_world_aft

	var new_position = global_position + movement

	new_position.x = clamp(new_position.x, min_x, max_x)
	new_position.y = clamp(new_position.y, min_y, max_y)

	global_position = new_position
	
func reset():
	self.zoom = start_zoom
	self.global_position = start_pos
	
func _input(event: InputEvent) -> void:
	if Input.is_key_pressed(KEY_SPACE):
		reset()
