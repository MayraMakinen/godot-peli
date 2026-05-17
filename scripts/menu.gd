extends Control


func _on_btn_2d_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/platformer_2d.tscn")


func _on_btn_3d_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/game_3d.tscn")


func _on_btn_quit_pressed() -> void:
	get_tree().quit()
