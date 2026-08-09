class_name Game_Over
extends Control


@onready var current_score_label: Label = $Background/CurrentScoreLabel
@onready var meteors_destroyed_label: Label = $Background/MeteorsDestroyedLabel
@onready var high_score_label: Label = $Background/HighScoreLabel
@onready var retry_button: Button = $Background/RetryButton
@onready var quit_button: Button = $Background/QuitButton

# do something with text color if new score is high score
# set all the values can connect signals
func _ready() -> void:
	current_score_label.text = "Your Score: " + str(GlobalManager.current_score)
	meteors_destroyed_label.text = "Meteors Destroyed: " + str(GlobalManager.meteors_destroyed)

	high_score_label.text = "High Score: " + str(GlobalManager.high_score)
	# do do if the high score is new
	new_high_score()

	# signals
	@warning_ignore("return_value_discarded")
	retry_button.pressed.connect(_on_retry_button_pressed)
	@warning_ignore("return_value_discarded")
	quit_button.pressed.connect(_on_quit_button_pressed)


func new_high_score() -> void:
	pass


# start over again
func _on_retry_button_pressed() -> void:
	@warning_ignore("return_value_discarded")
	get_tree().reload_current_scene()


# go back to main menu
func _on_quit_button_pressed() -> void:
	# I cannot preload this scene. Like it is a bug in the engine
	@warning_ignore("return_value_discarded")
	get_tree().change_scene_to_file("uid://no1ghe1ftjaf")