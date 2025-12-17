extends CanvasLayer

@onready var score_label: Label = $MarginContainer/ScoreLabel
@onready var lives_label: Label = $MarginContainer2/LivesLabel  

func _ready() -> void:
	SignalManager.on_score_update.connect(updateScore)
	SignalManager.on_lives_update.connect(updateLives)

func updateScore(newScore: int) -> void:
	score_label.text = "Puntos: " + str(newScore)

func updateLives(newLives: int) -> void:
	lives_label.text = "Vidas: " + str(newLives)
