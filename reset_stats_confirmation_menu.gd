extends Control


func _on_yes_pressed() -> void:
	Global.reset_stats()
	if(get_parent().has_method("set_stats")):
		get_parent().set_stats()
		Save.save_data(Global.stats)
	visible = false


func _on_no_pressed() -> void:
	visible = false
