extends Node

const default_dictionary: Dictionary = {"total": 0.0,"previous": 0.0, "number_of_timers": 0, "longest_timer": 0.0}
var stats: Dictionary = default_dictionary.duplicate()

func _ready() -> void:
	var statsTemp: Dictionary = Save.load_data()
	
	#loop used incase Dictinary updated so can load from old save file
	for item in statsTemp:
		stats[item] = statsTemp[item]

func get_formated_time(time: float) -> String:
	var formatedTime: String = ""

	var years: int = int(time / 31536000)
	var days: int = int(time / 86400) % 365
	var hours: int = int(time / 3600.0) % 24
	var minutes: int = int(time / 60.0) % 60
	var seconds: float = fmod(time, 60)
	
	if (years != 0):
		formatedTime = "%02d:%02d:%02d:%02d:%05.2f" % [years, days, hours, minutes, seconds]
	elif (days != 0):
		formatedTime = "%03d:%02d:%02d:%05.2f" % [days, hours, minutes, seconds]
	elif (hours != 0):
		formatedTime = "%02d:%02d:%05.2f" % [hours, minutes, seconds]
	elif (minutes != 0):
		formatedTime = "%02d:%05.2f" % [minutes, seconds]
	else: 
		formatedTime = "%05.2f" % [seconds]
		
	return formatedTime


func reset_stats() -> void:
	stats = default_dictionary.duplicate()
	pass

func _exit_tree() -> void:
	Save.save_data(stats)
