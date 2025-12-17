extends CharacterBody2D
class_name Player

@export var movement_speed: float = 1200.0
@export var dash_multiplier: float = 3.0

var _screen_size: Vector2

func _ready() -> void:
	_screen_size = get_viewport_rect().size

func _physics_process(delta: float) -> void:
	var current_speed := movement_speed

	if Input.is_action_pressed("dash"):
		current_speed *= dash_multiplier

	#region Character Movement (con delta como pidió el profe)
	if Input.is_action_pressed("move_left"):
		velocity.x = -current_speed * delta
	elif Input.is_action_pressed("move_right"):
		velocity.x = current_speed * delta
	else:
		velocity.x = 0.0
	#endregion

	velocity.y = 0.0

	move_and_slide()

	position.x = clampf(position.x, 0.0, _screen_size.x)
	position.y = clampf(position.y, 0.0, _screen_size.y)

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area is Fruit:
		GameManager.add_score(area.get_score())
		area.queue_free()
	elif area is Bomb:
		GameManager.lose_life(1)
		area.queue_free()
