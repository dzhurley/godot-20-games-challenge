class_name FroggerSpawner

extends Node2D

@export var spawn_delay = 2

var is_on_water: bool
var from_left: bool
var spawn_scene: PackedScene

func start_spawning(type: String, is_left: bool) -> void:
	is_on_water = type == 'water'
	from_left = is_left
	spawn_scene = load('res://games/frogger/lanes/spawn.tscn')

	var timer = Timer.new()
	timer.autostart = true
	timer.wait_time = spawn_delay
	timer.timeout.connect(_on_spawner_timeout)
	add_child(timer)

func _on_spawner_timeout() -> void:
	var new_spawn = spawn_scene.instantiate()
	new_spawn.from_left = from_left
	new_spawn.is_on_water = is_on_water
	add_child(new_spawn)
