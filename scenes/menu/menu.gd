extends MarginContainer

var mainLevelScene = preload("res://scenes/main_level/main_level.tscn")
var creditsScene = preload("res://scenes/credits/credits.tscn")

func _on_start_pressed() -> void:
	print("papu:v")
	get_tree().change_scene_to_packed(mainLevelScene)
	pass # Replace with function body.


func _on_finish_pressed() -> void:
	print("salir papu")
	get_tree().quit()


func _on_credits_pressed() -> void:
	get_tree().change_scene_to_packed(creditsScene)
	pass # Replace with function body.
