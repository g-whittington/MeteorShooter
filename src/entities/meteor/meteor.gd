class_name Meteor
extends Area2D


# specify the ranges for the differences
const MIN_SPEED: float = 300.0
const MAX_SPEED: float = 700.0

const MIN_ANGLE: float = -100.0
const MAX_ANGLE: float = 100.0

const MIN_SCALE: float = 0.5
const MAX_SCALE: float = 2

# have each meteor be a little different
var speed: float
var angle: float
var rotate_direction: int


func _ready() -> void:
	# set random stats
	speed = randf_range(MIN_SPEED, MAX_SPEED)
	angle = randf_range(MIN_ANGLE, MAX_ANGLE)

	rotate_direction = 1 if randf() >= 0.5 else -1

	# change scale
	var to_scale: float = randf_range(MIN_SCALE, MAX_SCALE)
	scale = Vector2(to_scale, to_scale)

	@warning_ignore("return_value_discarded")
	area_entered.connect(_die)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	# move down and over
	position += Vector2(angle, speed) * delta

	rotation += delta * rotate_direction

	var window_size: Vector2 = get_viewport().get_visible_rect().size

	# remove meteor when leaves bottom of screen
	if position.y > window_size.y + 100:
		queue_free()


func _die(area: Area2D) -> void:
	if area is Laser or area is Ship:
		queue_free()