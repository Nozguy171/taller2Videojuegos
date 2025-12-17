extends CanvasLayer

@onready var anim_player: AnimationPlayer = $AnimationPlayer
@onready var continueLabel: Label = $MarginContainer/VBoxContainer/ContinueLabel

var can_restart := false

func _ready() -> void:
	visible = false
	continueLabel.visible = false
	SignalManager.onPlayerDefeated.connect(showGameOver)

func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if not can_restart:
		return

	if event is InputEventKey and event.pressed:
		restart_game()

	if event is InputEventMouseButton and event.pressed:
		restart_game()

func showGameOver() -> void:
	get_tree().paused = true
	visible = true
	can_restart = false

	anim_player.play("new_animation")
	continueLabel.visible = true
	anim_player.queue("space_modulate")

	# esperar 2 segundos reales aunque esté pausado
	await get_tree().create_timer(2.0, true).timeout
	can_restart = true

func restart_game() -> void:
	get_tree().paused = false
	GameManager.reset()
	get_tree().reload_current_scene()
