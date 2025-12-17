extends Node2D

@export var spawn_y := -200.0

@export var fruit_speed_base := 250.0
@export var bomb_speed_base := 300.0

@export_range(0.0, 1.0, 0.01) var base_speed_prob := 0.30
@export_range(0.0, 1.0, 0.01) var varied_speed_prob := 0.70
@export var variation_pct := 1.50
@export_range(0.0, 1.0, 0.01) var bomb_chance := 0.40

@onready var timer: Timer = $Timer

func _ready():
	randomize()
	timer.timeout.connect(_spawn)

func _pick_speed(base_speed: float) -> float:
	var r := randf()

	if r < base_speed_prob:
		return base_speed

	if r < base_speed_prob + varied_speed_prob:
		return base_speed * randf_range(1.0 - variation_pct, 1.0 + variation_pct)

	return base_speed

func _spawn():
	var w := get_viewport_rect().size.x
	var x := randf_range(0.0, w)
	var pos := Vector2(x, spawn_y)

	if randf() < bomb_chance:
		var bomb_speed := _pick_speed(bomb_speed_base)
		ObjectMaker.create_bomb(pos, bomb_speed, 0)
	else:
		var fruit_speed := _pick_speed(fruit_speed_base)
		ObjectMaker.create_random_fruit(pos, fruit_speed, 1)
