extends Label


func _process(_delta: float) -> void:
	text = "health:"+str($'../../health_component'.health)
