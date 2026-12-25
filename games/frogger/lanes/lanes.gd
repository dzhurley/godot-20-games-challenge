extends Node2D

var spawner_scene = load('res://games/frogger/lanes/spawner.tscn')

# top to bottom spawners
var land_lanes = [475, 525, 575, 625, 675, 725]
var water_lanes = [125, 175, 225, 275, 325, 375]

var left_start_offset = 165
var right_start_offset = 1115
var offsets = [left_start_offset, right_start_offset]

func _ready() -> void:
	for lane in water_lanes:
		var spawner: FroggerSpawner = spawner_scene.instantiate()
		spawner.position = Vector2(offsets.pick_random(), lane)
		spawner.start_spawning('water', spawner.position.x == left_start_offset)
		add_child(spawner)

	for lane in land_lanes:
		var spawner: FroggerSpawner = spawner_scene.instantiate()
		spawner.position = Vector2(offsets.pick_random(), lane)
		spawner.start_spawning('land', spawner.position.x == left_start_offset)
		add_child(spawner)
