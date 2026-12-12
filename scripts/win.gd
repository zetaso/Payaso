extends Panel



func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/UI/Main_menu/main_menu.tscn")


func _on_next_level_pressed() -> void:
	if GlobalSignals.current_level< 4:
		GlobalSignals.current_level += 1
		GlobalSignals._play_level(GlobalSignals.current_level)
	else:
		GlobalSignals.current_level = 0
		get_tree().change_scene_to_file("res://scenes/UI/Main_menu/main_menu.tscn")
	
