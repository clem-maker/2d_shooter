extends Node
var target_vec : Vector2
var blickrichtung: bool #true = right,false = left
var player_position : Vector2

var explosion_position : Vector2



func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	if Input.is_action_just_pressed("restart"):
		get_tree().change_scene_to_file("uid://b0kxprreiuwlf")
	if Input.is_action_just_pressed("fullscreen_switch"):
		print_debug("changing window_mode...")
		#if DisplayServer.window_get_mode() == Window.MODE_WINDOWED:
		#	DisplayServer.window_set_mode(Window.MODE_FULLSCREEN)
		#	print("fullscreen")
		#else:
		#	DisplayServer.window_set_mode(Window.MODE_WINDOWED)
		#	print("window_mode")
