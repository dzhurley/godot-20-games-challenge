extends Node

@onready var brick_scene: PackedScene = load('res://games/breakout/brick.tscn')
@onready var viewport = get_viewport().get_visible_rect().size

signal level_complete
signal remove_life
signal score_point


func reset(current_level: int, reset_bricks: bool) -> void:
	$Paddle.reset(current_level);
	$Ball.reset(current_level);
	if reset_bricks:
		get_tree().call_group('bricks', 'queue_free')
		add_bricks(current_level);

	
func start() -> void:
	$Paddle.start();
	$Ball.start();


func add_bricks(current_level: int) -> void:
	var y = 150;
	var x = 150;
	var count = 0;
	while y < (viewport.y / 2 - 100):
		while x < (viewport.x - 150):
			var brick = add_brick(x, y, current_level)
			count += 1
			x += get_brick_width(brick) + 5
		x = 150
		y += 50

func add_brick(x: int, y: int, current_level: int) -> StaticBody2D:
	var brick: StaticBody2D = brick_scene.instantiate()
	brick.position = Vector2(x, y)
	brick.scale.x = 1.1 - (0.2 * current_level)
	brick.add_to_group('bricks')
	add_child(brick)
	brick.destroyed.connect(_on_brick_destroyed)
	brick.last_destroyed.connect(_on_last_brick_destroyed)
	return brick

func get_brick_width(brick: StaticBody2D) -> int:
	return brick.get_node('CollisionShape2D').shape.size.x * brick.scale.x

func _on_brick_destroyed() -> void:
	score_point.emit()


func _on_last_brick_destroyed() -> void:
	$Paddle.freeze()
	$Ball.freeze()
	level_complete.emit()


func _on_ball_exited() -> void:
	$Paddle.freeze()
	$Ball.freeze()
	remove_life.emit()
