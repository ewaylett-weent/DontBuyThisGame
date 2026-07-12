extends Control

func _ready() -> void:
	set_stats()

func _on_quit_pressed() -> void:
	queue_free()


func _on_reset_pressed() -> void:
	$reset_confirmation_menu.visible = true

func set_stats() -> void:
	$VBoxContainer/longestTimerNumber.text = Global.get_formated_time(Global.stats["longest_timer"])
	$VBoxContainer/numberOfTimersNumber.text = str(Global.stats["number_of_timers"]).pad_decimals(0)
