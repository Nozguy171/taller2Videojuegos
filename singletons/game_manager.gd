extends Node

var score: int = 0
var lives: int = 3

func _ready() -> void:
	reset()

func reset() -> void:
	score = 0
	lives = 3
	SignalManager.on_score_update.emit(score)
	SignalManager.on_lives_update.emit(lives)

func add_score(amount: int) -> void:
	score += amount
	SignalManager.on_score_update.emit(score)

func lose_life(amount: int = 1) -> void:
	lives -= amount
	SignalManager.on_lives_update.emit(lives)
	if lives <= 0:
		SignalManager.onPlayerDefeated.emit()
