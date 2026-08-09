class_name Global_Manager
extends Node


# controls how fast meteors spawn
enum Difficulty {
	EASY,
	MEDIUM,
	HARD
}

# give default
var game_difficulty: Difficulty = Difficulty.MEDIUM

# define score tracking measures
var high_score: int = 0

var current_score: int = 0
var meteors_destroyed: int = 0


# update score if highest
func update_high_score() -> void:
	if current_score > high_score:
		high_score = current_score