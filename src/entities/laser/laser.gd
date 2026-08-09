class_name Laser
extends Area2D


@export var speed: int = 500


func _ready() -> void:
	# to know to die
	@warning_ignore("return_value_discarded")
	area_entered.connect(_die)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position.y -=speed * delta

	# remove laser when leaves top of screen
	if position.y < 0:
		queue_free()


func _die(area: Area2D) -> void:
	if area is Meteor:
		queue_free()