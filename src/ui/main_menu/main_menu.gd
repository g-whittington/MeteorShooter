extends Control


# consider using export variables in future projects
const LEVEL: PackedScene = preload("uid://coatse0jvn13q")

@onready var easy_button: Button = $DifficultyOptions/EasyButton
@onready var medium_button: Button = $DifficultyOptions/MediumButton
@onready var hard_button: Button = $DifficultyOptions/HardButton

@onready var quit_button: Button = $QuitButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	@warning_ignore("return_value_discarded")
	easy_button.pressed.connect(_on_easy_button_pressed)
	@warning_ignore("return_value_discarded")
	medium_button.pressed.connect(_on_medium_button_pressed)
	@warning_ignore("return_value_discarded")
	hard_button.pressed.connect(_on_hard_button_pressed)

	@warning_ignore("return_value_discarded")
	quit_button.pressed.connect(_on_quit_button_pressed)


func go_to_game() -> void:
	@warning_ignore("return_value_discarded")
	get_tree().change_scene_to_packed(LEVEL)


# set the game difficulty and start game
func _on_easy_button_pressed() -> void:
	GlobalManager.game_difficulty = GlobalManager.Difficulty.EASY
	go_to_game()

func _on_medium_button_pressed() -> void:
	GlobalManager.game_difficulty = GlobalManager.Difficulty.MEDIUM
	go_to_game()

func _on_hard_button_pressed() -> void:
	GlobalManager.game_difficulty = GlobalManager.Difficulty.HARD
	go_to_game()


func _on_quit_button_pressed() -> void:
	get_tree().quit()