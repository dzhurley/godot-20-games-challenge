extends Area2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var raycast: RayCast2D = $RayCast2D

signal died
signal finished


@export var move_speed = 6
var duration = 1.0 / move_speed
var moving = false
var start_position: Vector2
var tile_size: int
var active = true
var riding: Node2D = null


func _ready() -> void:
	self.body_shape_entered.connect(_on_body_shape_entered)
	self.body_shape_exited.connect(_on_body_shape_exited)
	sprite.speed_scale = move_speed * 2


func position_at_start(start_position: Vector2, level_tile_size: int) -> void:
	tile_size = level_tile_size
	position = start_position.snapped(Vector2.ONE * tile_size)
	position.x += 15
	position += Vector2.ONE * tile_size / 2


func _process(_delta: float) -> void:
	if riding:
		position.x = riding.global_position.x


func _unhandled_input(_event: InputEvent) -> void:
	if !active:
		return
		
	var horizontal := Input.get_axis("ui_left", "ui_right")
	var vertical := Input.get_axis("ui_down", "ui_up")

	move(horizontal, vertical)


func move(x: float, y: float):
	if moving:
		return

	var animation
		
	var direction: Vector2
	if x < 0:
		animation = 'left'
		direction = Vector2.LEFT
	elif x > 0:
		animation = 'right'
		direction = Vector2.RIGHT
	elif y < 0:
		animation = 'down'
		direction = Vector2.DOWN
	elif y > 0:
		animation = 'up'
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
		duration,
	).set_trans(Tween.TRANS_SINE)

	moving = true
	sprite.play(animation)
	await tween.finished
	moving = false


func _on_body_shape_entered(body_rid: RID, body: Node2D, _body_shape_index: int, _local_shape_index: int) -> void:
	if body is TileMapLayer:
		if riding:
			return
		var coords = body.get_coords_for_body_rid(body_rid)
		var tile = body.get_cell_tile_data(coords)
		if tile.get_custom_data('kills'):
			die()
		elif tile.get_custom_data('goal'):
			finish()
		return
	
	if body.is_on_water:
		riding = body
		return

	die()


func _on_body_shape_exited(_body_rid: RID, body: Node2D, _body_shape_index: int, _local_shape_index: int) -> void:
	if body is TileMapLayer:
		return
	if body.is_on_water:
		riding = null


func die():
	died.emit()
	queue_free()

func finish():
	active = false
	self.body_shape_entered.disconnect(_on_body_shape_entered)
	finished.emit()
