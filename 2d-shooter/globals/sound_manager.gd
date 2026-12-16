extends Control

func _ready() -> void:
	$backgorund_musik.play()
func _on_backgorund_musik_finished() -> void:
	$backgorund_musik.play()
func stop_background_musik() ->void:
	$backgorund_musik.stop()
func start_background_musik() ->void:
	$backgorund_musik.play()
