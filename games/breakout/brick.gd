extends StaticBody2D

@onready var brick_sfx: AudioStreamPlayer = $BrickSound
@onready var last_brick_sfx: AudioStreamPlayer = $LastBrickSound

signal last_destroyed
signal destroyed

func _ready() -> void:
	brick_sfx.finished.connect(_on_brick_sfx_finished)
	last_brick_sfx.finished.connect(_on_brick_sfx_finished)

func _on_brick_sfx_finished():
	queue_free()

func destroy() -> void:
	hide()
	destroyed.emit()
	var remaining_bricks = get_tree().get_nodes_in_group('bricks')
	if len(remaining_bricks) == 1:
		last_brick_sfx.play()
		last_destroyed.emit()
	else:
		brick_sfx.play()
