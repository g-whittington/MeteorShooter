class_name Ship
extends Area2D

signal fire_laser


var can_shoot: bool = true

@onready var shot_timer: Timer = $ShotTimer


# connect signals in code to have more control
func _ready() -> void:
	@warning_ignore("return_value_discarded")
	shot_timer.timeout.connect(_on_shot_timer_timeout)

# watch for mouse click to shoot laser
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("shoot") and can_shoot:
		can_shoot = false
		fire_laser.emit()
		shot_timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	# get the mouse position
	var mouse_position: Vector2 = get_global_mouse_position()

	# make ship follow the mouse
	position = mouse_position

	# get the window size
	var screen_size: Vector2 = get_viewport().get_visible_rect().size

	# keep ship in the window
	position.x = clamp(position.x, 0, screen_size.x)
	position.y = clamp(position.y, 0, screen_size.y)


func die() -> void:
	queue_free()

# limit shooting
func _on_shot_timer_timeout() -> void:
	can_shoot = true