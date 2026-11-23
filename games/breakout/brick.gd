extends StaticBody2D

signal last_destroyed
signal destroyed

func destroy() -> void:
	queue_free()
	destroyed.emit()
	var remaining_bricks = get_tree().get_nodes_in_group('bricks')
	if len(remaining_bricks) == 1:
		last_destroyed.emit()
