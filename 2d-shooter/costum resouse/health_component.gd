extends Node
@export var health : int 
signal died
func _physics_process(_delta: float) -> void:
	if health == 0:
		died.emit()
func _on_died() -> void:
	get_parent().queue_free()
