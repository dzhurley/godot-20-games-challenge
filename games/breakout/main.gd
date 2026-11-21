extends Node


var score = 0
var lives_remaining = 3


func _on_ui_start() -> void:
	$UI.update_score(score)
	$Level.start()


func game_over() -> void:
	$UI.game_over()


func _on_level_remove_life() -> void:
	lives_remaining -= 1
	$UI.update_lives(lives_remaining)
	if lives_remaining == 0:
		game_over()
	else:
		$UI/Countdown.show()
		$UI.start_countdown(false)


func _on_level_score_point() -> void:
	score += 1
	$UI.update_score(score)


func _on_ui_reset(reset_bricks: bool) -> void:
	if reset_bricks:
		score = 0
		$UI.update_score(score)
		lives_remaining = 3
		$UI.update_lives(lives_remaining)
	$Level.reset(reset_bricks)
