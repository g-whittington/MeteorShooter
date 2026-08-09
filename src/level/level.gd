class_name Level
extends Node2D


const METEOR: PackedScene = preload("uid://c7i1pkmfv6u2f")
const LASER: PackedScene = preload("uid://ckjqw18h8kogn")
const GAME_OVER_MENU: PackedScene = preload("uid://b8yycffkad8v4")

# player ship
@onready var ship: Ship = $Ship

# where and when to spawn meteors
@onready var meteor_spawners: Node2D = $MeteorSpawners
@onready var meteor_spawner_timer: Timer = $MeteorSpawnerTimer

@onready var score_timer: Timer = $ScoreTimer

@onready var user_interface: CanvasLayer = $UI
@onready var survive_score_label: Label = $UI/SurviveScoreLabel
@onready var meteror_destroy_score_label: Label = $UI/MeteorDestroyScoreLabel

# audios
@onready var laser_sound: AudioStreamPlayer = $LaserAudio
@onready var explosion_sound: AudioStreamPlayer = $ExplosionAudio
@onready var music: AudioStreamPlayer = $Music


func _ready() -> void:
	# connect signals
	@warning_ignore("return_value_discarded")
	ship.fire_laser.connect(_fire_laser)

	@warning_ignore("return_value_discarded")
	meteor_spawner_timer.timeout.connect(_on_meteor_spawner_timer_timeout)

	@warning_ignore("return_value_discarded")
	score_timer.timeout.connect(_on_score_timer_timeout)

	@warning_ignore("return_value_discarded")
	music.finished.connect(_on_music_finished)

	# use game difficulty
	set_game_difficulty()

	# clear scores
	GlobalManager.current_score = 0
	GlobalManager.meteors_destroyed = 0

# uses the game selected game difficulty and sets meteor spawn speed based on it
func set_game_difficulty() -> void:
	match GlobalManager.game_difficulty:
		GlobalManager.Difficulty.EASY:
			meteor_spawner_timer.wait_time = 0.9
		GlobalManager.Difficulty.MEDIUM:
			meteor_spawner_timer.wait_time = 0.4
		GlobalManager.Difficulty.HARD:
			meteor_spawner_timer.wait_time = 0.15

	
# spawn laser on shoot
func _fire_laser() -> void:
	# create and add child
	var laser: Laser = LASER.instantiate()
	add_child(laser)

	# set position
	laser.position = get_global_mouse_position()

	# make sound
	laser_sound.play()


# spawn meteor from top of screen
func _on_meteor_spawner_timer_timeout() -> void:
	# create adn add child
	var meteor: Meteor = METEOR.instantiate()
	add_child(meteor)

	# connect signal
	@warning_ignore("return_value_discarded")
	meteor.area_entered.connect(_on_meteor_entered)

	# get and set starting position
	var meteor_start_position: Vector2 = meteor_spawners.get_children().pick_random().position
	meteor.position = meteor_start_position


func _on_meteor_entered(area: Area2D) -> void:
	# handle different bodies
	if area is Ship :
		# if ship dies, stop all systems
		ship.die()

		music.stop()
		score_timer.stop()

		# see if new high score
		GlobalManager.update_high_score()

		# bring up the rest menu
		var game_over_menu: Game_Over = GAME_OVER_MENU.instantiate()
		user_interface.add_child(game_over_menu)
		
	elif area is Laser:
		# sub-score of to count number of destroyed meteors
		GlobalManager.meteors_destroyed += 1
		meteror_destroy_score_label.text = "METEORS DESTROYED: " + str(GlobalManager.meteors_destroyed )

		# play the sound
		explosion_sound.play()

		
# this score is based on time alive
func _on_score_timer_timeout() -> void:
	GlobalManager.current_score += 1
	survive_score_label.text = "SCORE: " + str(GlobalManager.current_score)


func _on_music_finished() -> void:
	music.play()