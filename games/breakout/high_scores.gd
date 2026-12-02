extends MarginContainer

@onready var back: Button = $MarginContainer/VBoxContainer/Back
@onready var scores: Label = $MarginContainer/VBoxContainer/Scores

signal exited_high_scores

var top_scores = {}

func update_list(initials: String, score: int):
	top_scores[initials] = score
	redraw_list()

func redraw_list():
	scores.text = ''
	for name in top_scores:
		scores.text += name + ' ... ' + str(top_scores[name]) + '\n'

func reveal():
	show()
	back.grab_focus()

func _on_back_pressed() -> void:
	exited_high_scores.emit()
