extends Control

func _ready() -> void:
	$VBoxContainer/longestTimerNumber.text = Global.get_formated_time(Global.stats["longest_timer"])
	$VBoxContainer/numberOfTimersNumber.text = str(Global.stats["number_of_timers"]).pad_decimals(0)

func _on_quit_pressed() -> void:
	queue_free()
