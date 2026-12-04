extends Control


signal game_started


func _on_play_pressed() -> void:
	hide()
	game_started.emit()


func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")
