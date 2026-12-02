extends CanvasLayer

@onready var game_over_screen: Control = $GameOver

var countdown = 4

signal start
signal fresh
signal reset
signal new_high_score

func _ready() -> void:
	get_node("%Play").grab_focus()

func game_over(final_score: int) -> void:
	game_over_screen.reveal(final_score)

func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")

func _on_play_pressed() -> void:
	fresh.emit()
	$MainMenu.hide()
	$HUD.show()
	$Countdown.show()
	start_countdown(true)

func _on_restarted() -> void:
	fresh.emit()
	$Countdown.show()
	start_countdown(true)

func _on_backed() -> void:
	$MainMenu.show()
	$HUD.hide()
	get_node('%Play').grab_focus()

func update_lives(lives_remaining: int) -> void:
	get_node('%Lives').text = "Lives: %d" % lives_remaining

func update_score(score: int) -> void:
	get_node('%Score').text = "Score: %d" % score

func start_countdown(reset_bricks: bool) -> void:
	countdown = 3
	reset.emit(reset_bricks)
	$StartTimer.start()
	_on_start_timer_timeout()

func _on_start_timer_timeout() -> void:
	update_countdown(countdown)
	if countdown == 0:
		$StartTimer.stop()
		start.emit()
	countdown -= 1

func update_countdown(value: int) -> void:
	if value > 0:
		$Countdown.text = "%d" % value
	else:
		$Countdown.text = "Go!"
		var go_timer = get_tree().create_timer(1)
		go_timer.timeout.connect(hide_go)

func hide_go():
	$Countdown.text = ""
	$Countdown.hide()

func complete_level() -> void:
	$LevelComplete.show()
	for node in get_node('LevelComplete').get_children():
		node.show()
		await get_tree().create_timer(0.6).timeout
	$Countdown.show()
	start_countdown(true)

	for node in get_node('LevelComplete').get_children():
		node.hide()
	$LevelComplete.hide()

func update_high_scores(initials: String, score: int):
	get_node('HighScores').update_list(initials, score)

func _on_game_over_new_high_score(initials: String) -> void:
	new_high_score.emit(initials)

func _on_scores_back_pressed() -> void:
	$MainMenu.show()
	$HighScores.hide()
	get_node("%Play").grab_focus()

func _on_scores_pressed() -> void:
	$MainMenu.hide()
	$HighScores.reveal()
