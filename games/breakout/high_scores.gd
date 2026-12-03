extends MarginContainer

@onready var back: Button = $MarginContainer/VBoxContainer/Back
@onready var scores: Label = $MarginContainer/VBoxContainer/Scores

const SCORES_FILE = "user://scores.json"

signal exited_high_scores

var top_scores

func save_scores():
	var scores = FileAccess.open(SCORES_FILE, FileAccess.WRITE)
	scores.store_line(JSON.stringify(top_scores))

func _ready() -> void:
	if not FileAccess.file_exists(SCORES_FILE):
		save_scores()

	var scores = FileAccess.open(SCORES_FILE, FileAccess.READ)
	while scores.get_position() < scores.get_length():
		var json_string = scores.get_line()
		var json = JSON.new()
		json.parse(json_string)
		top_scores = json.data

	redraw_list()

func update_list(initials: String, score: int):
	top_scores[initials] = score
	save_scores()
	redraw_list()

func redraw_list():
	scores.text = ''
	for name in top_scores:
		scores.text += name + ' ... ' + str(int(top_scores[name])) + '\n'

func reveal():
	show()
	back.grab_focus()

func _on_back_pressed() -> void:
	exited_high_scores.emit()
