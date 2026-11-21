extends RigidBody2D


var direction
@export var max_despawn_time : float = .5
@export var SPEED : float = 2 # time to despawn
var time : float
var instanz_explosion

func vec_length(dir:Vector2) ->float:
	return sqrt((dir.x**2)  +  (dir.y**2))
func _ready() ->void:
	$Timer.wait_time = max_despawn_time
	$Timer.start()
	direction = (Global.target_vec)
	linear_velocity = direction*SPEED
func deleting(objekt) ->void:
	if is_instance_valid(objekt):
		objekt.queue_free()
func _on_timer_timeout() -> void:
	if is_instance_valid(self):
		load_explosion()
		deleting(self)
func _on_area_2d_body_entered(_body: Node2D) -> void:
	load_explosion()
	return
func random_explosion_scale() -> Vector2:
	var random_scale = randf_range(.6,1.2)
	return Vector2(random_scale,random_scale)
func random_explosion_rotation()-> float:
	return randf_range(-360,360)
func random_explosion_offset()->Vector2:
	return Vector2(randf_range(-10,10),randf_range(-10,10))
func randomnis_explosion_combined() ->void:
	instanz_explosion.scale = random_explosion_scale()
	instanz_explosion.rotation = rad_to_deg(random_explosion_rotation())
	instanz_explosion.position += random_explosion_offset()
func load_explosion()->void:
	instanz_explosion = load("uid://bjh4ennhrtdj8").instantiate()
	instanz_explosion.position = position
	randomnis_explosion_combined()
	add_sibling(instanz_explosion)
	deleting(self)
