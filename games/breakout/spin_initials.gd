extends HBoxContainer

@onready var first: Label = $First
@onready var middle: Label = $Middle
@onready var last: Label = $Last
@onready var submit_score: Button = $SubmitScore

signal submitted

const ALPHABET = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'

var values = [0, 0, 0]
var initials = ['A', 'A', 'A']

func reveal():
	submit_score.text = 'Submit'
	initials = ['A', 'A', 'A']
	first.grab_focus()

func _input(event: InputEvent) -> void:
	var index = -1
	var focused = get_viewport().gui_get_focus_owner()
	
	if focused == first:
		index = 0
	elif focused == middle:
		index = 1
	elif focused == last:
		index = 2
	else:
		return

	if event.is_action_pressed('ui_up'):
		_on_prev(index)
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed('ui_down'):
		_on_next(index)
		get_viewport().set_input_as_handled()

func update_letter(index: int, value: int):
	values[index] = value
	initials[index] = ALPHABET[values[index]]
	if index == 0:
		first.text = initials[index]
	elif index == 1:
		middle.text = initials[index]
	elif index == 2:
		last.text = initials[index]

func _on_prev(index: int):
	if values[index] == 0:
		update_letter(index, ALPHABET.length() - 1)
	else:
		update_letter(index, values[index] - 1)

func _on_next(index: int):
	if values[index] == ALPHABET.length() - 1:
		update_letter(index, 0)
	else:
		update_letter(index, values[index] + 1)

func _on_submit_score_pressed() -> void:
	var name = initials[0] + initials[1] + initials [2]
	submitted.emit(name)
	submit_score.text = 'Saved!'
