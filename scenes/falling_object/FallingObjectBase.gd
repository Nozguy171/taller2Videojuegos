extends Area2D
class_name FallingObjectBase

var _DIRECTION := Vector2.DOWN
var _falling_speed: float = 0.0
var _score: int = 0

func _process(delta: float) -> void:
	position += _DIRECTION * delta * _falling_speed

func custom_init(falling_speed: float, score: int) -> void:
	_falling_speed = falling_speed
	_score = score

func get_score() -> int:
	return _score
