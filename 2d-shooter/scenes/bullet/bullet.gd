extends RigidBody2D

@export var max_despawn_time : float = .5
@export var SPEED : float = 2 # time to despawn

var direction
var instanz_explosion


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
func randomnis_explosion_combined() ->void:
	instanz_explosion.scale *= randf_range(.6,1.2)
	instanz_explosion.rotation = randf()*TAU
	instanz_explosion.position += Vector2(randf_range(-10,10),randf_range(-10,10))
func load_explosion()->void:
	instanz_explosion = preload("uid://bjh4ennhrtdj8").instantiate()
	instanz_explosion.position = position
	randomnis_explosion_combined()
	call_deferred("add_sibling",instanz_explosion)
	deleting(self)
