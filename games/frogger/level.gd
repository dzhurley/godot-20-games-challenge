extends Node2D


@onready var player: CharacterBody2D = $Player


var width: int = ProjectSettings.get_setting("display/window/size/viewport_width")
var height: int = ProjectSettings.get_setting("display/window/size/viewport_height")


func _ready() -> void:
	player.position.x = (width / 2) - 24
	player.position.y = height - 48
