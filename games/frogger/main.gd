extends Node


var level_scene: PackedScene = preload('res://games/frogger/level.tscn')


func _on_ui_game_started() -> void:
	var level = level_scene.instantiate()
	add_child(level)
