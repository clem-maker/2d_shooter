extends CharacterBody2D
const SPEED : int = 250
var direction : Vector2
var on_Screen : bool = false
@export_group("chasing")
@export var min_distance_chasing : float = 320
@export var max_distance_chasing : float = 360

@export var health_component : Resource
func _ready() -> void:
	pass
func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	on_Screen = true
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	on_Screen = false
func _on_area_2d_body_entered(body: Node2D) -> void:
	print(body.name," hit enemy")
	if body.name == "bullet":
		$health_component.health -=1
func get_player_distance() -> Vector2:
	var player_position = Global.player_position #ziel
	var gegner_position = position #position
	return player_position - gegner_position
func get_gegner_movment()->Vector2:
	if on_Screen:
		if direction.length() > max_distance_chasing:
			return direction.normalized() * SPEED #run toward player if player is in reach
		elif direction.length() in range(min_distance_chasing,max_distance_chasing+1):
			return Vector2.ZERO
		elif direction.length() <min_distance_chasing:
			return -direction.normalized() * SPEED# run away from paleyr if player to close
		else: return Vector2.ZERO
	else:return Vector2.ZERO# no mevment if player is out of reach
func _physics_process(_delta: float) -> void:
	is_dead()
	direction = get_player_distance()
	velocity = get_gegner_movment()
	move_and_slide()
func is_dead()->void:
	if $health_component.health == 0:
		queue_free()
