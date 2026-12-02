extends Control

@onready var score_display: Label = $MarginContainer/VBoxContainer/ScoreDisplay
@onready var spin_initials: HBoxContainer = %SpinInitials

signal new_high_score
signal restarted
signal backed

func reveal(score: int):
	score_display.text = 'Final Score: ' + str(score)
	show()
	spin_initials.reveal()

func _on_restart_pressed() -> void:
	hide()
	score_display.text = 'Final Score: '
	restarted.emit()

func _on_back_pressed() -> void:
	hide()
	score_display.text = 'Final Score: '
	backed.emit()

func _on_spin_initials_submitted(initials: String) -> void:
	new_high_score.emit(initials)
