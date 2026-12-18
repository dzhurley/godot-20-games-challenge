extends Area2D


@onready var raycast: RayCast2D = $RayCast2D

signal died
signal finished


@export var move_speed = 6
var moving = false
var start_position: Vector2
var tile_size: int


func _ready() -> void:
	self.body_shape_entered.connect(_on_body_shape_entered)


func position_at_start(x: int, y: int, level_tile_size: int) -> void:
	tile_size = level_tile_size
	start_position = Vector2(x, y)
	position = start_position.snapped(Vector2.ONE * tile_size)
	position.x += 15
	position += Vector2.ONE * tile_size / 2

func _unhandled_input(_event: InputEvent) -> void:
	var horizontal := Input.get_axis("ui_left", "ui_right")
	var vertical := Input.get_axis("ui_down", "ui_up")

	move(horizontal, vertical)


func move(x: float, y: float):
	if moving:
		return
		
	var direction: Vector2
	if x < 0:
		direction = Vector2.LEFT
	elif x > 0:
		direction = Vector2.RIGHT
	elif y < 0:
		direction = Vector2.DOWN
	elif y > 0:
		direction =  Vector2.UP

	if !direction:
		return

	raycast.target_position = direction * tile_size
	raycast.force_raycast_update()
	if raycast.is_colliding():
		return
		
	var tween = create_tween()
	tween.tween_property(
		self,
		"position",
		position + raycast.target_position,
		1.0 / move_speed,
	).set_trans(Tween.TRANS_SINE)
	print('pre move ', position)
	moving = true
	await tween.finished
	moving = false
	print('post move ', position)


func _on_body_shape_entered(body_rid: RID, body: Node2D, _body_shape_index: int, _local_shape_index: int) -> void:
	if body is TileMapLayer:
		var coords = body.get_coords_for_body_rid(body_rid)
		var tile = body.get_cell_tile_data(coords)
		if tile.get_custom_data('kills'):
			print('ded!')
			died.emit()
		elif tile.get_custom_data('goal'):
			print('safe!')
			finished.emit()
	else:
		print('other ', body)


func _on_body_entered(body: Node2D) -> void:
	print('_on_body_entered ', body)
