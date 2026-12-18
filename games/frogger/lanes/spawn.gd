extends AnimatableBody2D

var from_left = true
var speed = 50

func _process(delta: float) -> void:
	if from_left:
		position.x += speed * delta
	else:
		position.x -= speed * delta

func _on_exit() -> void:
	queue_free()
