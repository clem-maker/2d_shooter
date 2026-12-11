extends CharacterBody2D
const SPEED : int = 250
var direction
var on_Screen : bool = false
var chasing : bool = false
@export_group("chasing")
@export var min_distance_chasing : float
@export var max_distance_chasing : float
func _ready() -> void:
	chasing = false
func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	on_Screen = true
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	on_Screen = false
func _on_area_2d_body_entered(_body: Node2D) -> void:
	print("Enemy hit")
func get_player_distance() -> Vector2:
	var player_position = Global.player_position #ziel
	var gegner_position = position #position
	return player_position - gegner_position
func get_gegner_movment()->Vector2:
	if on_Screen==false: return Vector2.ZERO# no mevment if player is out of reach
	elif abs(direction.length()) > 340: return direction.normalized() * SPEED #run toward player if player is in reach
	else :return -direction.normalized() * SPEED# run away from paleyr if player to close
func _physics_process(_delta: float) -> void:
	direction = get_player_distance()
	velocity = get_gegner_movment()
	move_and_slide()
func get_direction():
	pass
