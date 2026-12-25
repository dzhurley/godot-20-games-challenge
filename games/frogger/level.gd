extends Node2D

@onready var tilemap: TileMapLayer = $TileMapLayer
@onready var player_scene: PackedScene = load('res://games/frogger/player.tscn')

var width: int = ProjectSettings.get_setting("display/window/size/viewport_width")
var height: int = ProjectSettings.get_setting("display/window/size/viewport_height")
var tile_size: int = -1


func _ready() -> void:
	tile_size = tilemap.tile_set.tile_size.x
	_reset_player()


func _get_player_start_position():
	return Vector2((width - tile_size) / 2, height - tile_size)


func _reset_player():
	var player := player_scene.instantiate()
	player.died.connect(_on_player_died)
	player.finished.connect(_on_player_finished)

	player.position_at_start(
		_get_player_start_position(),
		tile_size,
	)
	add_child(player)


func _on_player_died():
	print('player died')
	call_deferred('_reset_player')


func _on_player_finished():
	print('player finished')
	call_deferred('_reset_player')
