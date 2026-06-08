extends Node

var times: Dictionary

func _ready() -> void:
	times = Save.load_data().duplicate()
	
func _exit_tree() -> void:
	Save.save_data(times)
