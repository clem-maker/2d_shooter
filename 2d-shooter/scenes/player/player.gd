extends CharacterBody2D

@export var SPEED : float = 120
var direction : Vector2
const BIGGEST_CAMERA_ZOOM : float = 10
const SMALEST_CAMERA_ZOOM : float = .5
var is_jumping : bool = false
#const BESCHLEUNIGUNG : int = 200
var zoom_goal : Vector2 = Vector2(1, 1)
var facing_right : bool


func _input(_event: InputEvent) -> void:
	if Input.is_action_pressed("down"):
		direction.y = SPEED
	if Input.is_action_pressed("up"):
		direction.y = -SPEED
	if Input.is_action_pressed("right"):
		direction.x = SPEED
	if Input.is_action_pressed("left"):
		direction.x = -SPEED
	if Input.is_action_pressed("right"):
		scale.x = abs(scale.x)
	elif Input.is_action_pressed("left"):
		#print(scale.x)
		scale.x = -abs(scale.x)
		#print(scale.x)
func _process(_delta: float) -> void:
	#camer_soom
# Zoom-Ziel setzen beim Tastendruck
	if Input.is_action_just_pressed("soom_in"):
		if zoom_goal.x <= BIGGEST_CAMERA_ZOOM:
			zoom_goal *= 1.1
	if Input.is_action_just_pressed("soom_out"):
		if zoom_goal.x >= SMALEST_CAMERA_ZOOM:
			zoom_goal /= 1.1

	# jeden Frame smooth zum Ziel gleiten
	$Camera2D.zoom = lerp($Camera2D.zoom, zoom_goal, 0.1)
			

	#animation
	if direction != Vector2.ZERO:
		if Input.is_action_pressed("down") or Input.is_action_pressed("right") or\
		Input.is_action_pressed("left") or Input.is_action_pressed("up"):
			if not $AnimationPlayer.current_animation == "walk":
				$AnimationPlayer.play("walk")
		else:
			$AnimationPlayer.play("slow_down")
	else: $AnimationPlayer.play("RESET")#keine Animation
	
	#smoth camera
	$Camera2D.global_position = lerp($Camera2D.global_position, global_position,clamp(0.09 * $Camera2D.zoom.x,0,1))
	
	Global.player_position = position
func _physics_process(delta: float) -> void:
		#entschleunigung
	var moving_x = Input.is_action_pressed("right") or Input.is_action_pressed("left")
	var moving_y = Input.is_action_pressed("up") or Input.is_action_pressed("down")

	if not moving_x:direction.x *= 0.8
	if not moving_y:direction.y *= 0.8
	velocity = direction.normalized()  * delta 
	move_and_slide()
	#collision
	#if not test_move(global_transform,velocity):
	#	position+= velocity
	#else:
	#	if not test_move(global_transform, Vector2(velocity.x, 0)):
	#		position += Vector2(velocity.x, 0)
	#	if not test_move(global_transform, Vector2(0, velocity.y)):
	#		position += Vector2(0,velocity.y)
	#var kollision = move_and_collide(velocity)
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "bullet":
		$health_component.health -= 1
