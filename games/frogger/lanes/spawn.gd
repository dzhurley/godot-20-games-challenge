extends AnimatableBody2D

var is_on_water = false
var from_left = true
var speed = 100


func _process(delta: float) -> void:
	if from_left:
		position.x += speed * delta
	else:
		position.x -= speed * delta


func _on_exit() -> void:
	queue_free()
