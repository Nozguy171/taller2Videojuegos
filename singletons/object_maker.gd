extends Node

var fruit_scenes := [
	preload("res://scenes/falling_object/fruit/Fruit1.tscn"),
	preload("res://scenes/falling_object/fruit/Fruit2.tscn"),
	preload("res://scenes/falling_object/fruit/Fruit3.tscn"),
]

var bomb_scene := preload("res://scenes/falling_object/bomb/Bomb.tscn")

func create_random_fruit(pos: Vector2, speed: float, score: int) -> Node2D:
	var scene: PackedScene = fruit_scenes[randi() % fruit_scenes.size()]
	var obj := scene.instantiate() as Node2D
	get_tree().current_scene.add_child(obj)
	obj.global_position = pos
	obj.custom_init(speed, score)
	return obj

func create_bomb(pos: Vector2, speed: float, score: int = 0) -> Node2D:
	var obj := bomb_scene.instantiate() as Node2D
	get_tree().current_scene.add_child(obj)
	obj.global_position = pos
	obj.custom_init(speed, score)
	return obj
