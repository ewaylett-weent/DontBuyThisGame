extends Node

var stats: Dictionary

func _ready() -> void:
	stats = Save.load_data().duplicate()
	
func _exit_tree() -> void:
	Save.save_data(stats)
