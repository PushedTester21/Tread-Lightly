extends Control

func _on_play_pressed() -> void:
	get_parent().change_scene("res://scenes/world/world.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()
	
