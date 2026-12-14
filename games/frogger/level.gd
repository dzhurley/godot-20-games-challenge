extends Node2D

@onready var tilemap: TileMapLayer = $TileMapLayer
@onready var player_scene: PackedScene = load('res://games/frogger/player.tscn')

var width: int = ProjectSettings.get_setting("display/window/size/viewport_width")
var height: int = ProjectSettings.get_setting("display/window/size/viewport_height")

func _ready() -> void:
	var player: Area2D = player_scene.instantiate()
	var tile_size = tilemap.tile_set.tile_size.x
	player.position_at_start(
		(width - tile_size) / 2,
		height - tile_size,
		tile_size,
	)
	add_child(player)
