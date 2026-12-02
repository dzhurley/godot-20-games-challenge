extends Node

var current_level = 1
var score = 0
var lives_remaining = 3

func _on_ui_start() -> void:
	$Level.start()

func _on_ui_fresh() -> void:
	current_level = 1
	score = 0
	$UI.update_score(score)
	lives_remaining = 3
	$UI.update_lives(lives_remaining)
	_on_ui_reset(true)

func game_over() -> void:
	$UI.game_over(score)

func _on_level_remove_life() -> void:
	lives_remaining -= 1
	$UI.update_lives(lives_remaining)
	if lives_remaining == 0:
		game_over()
	else:
		$Level.reset(current_level, false)
		$UI/Countdown.show()
		$UI.start_countdown(false)

func _on_level_score_point() -> void:
	score += 1
	$UI.update_score(score)

func _on_ui_reset(reset_bricks: bool) -> void:
	$Level.reset(current_level, reset_bricks)

func _on_level_complete() -> void:
	current_level += 1
	$UI.complete_level()

func _on_ui_new_high_score(initials: String) -> void:
	$UI.update_high_scores(initials, score)
