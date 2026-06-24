extends Control

@onready var label = $VBoxContainer/RichTextLabel
var time_elapsed = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time_elapsed += delta
	label.clear()
	label.add_text(Global.get_formated_time(time_elapsed))


func _on_quit_button_pressed() -> void:
	Global.stats["number_of_timers"] += 1
	Global.stats["previous"] = time_elapsed
	Global.stats["total"] += time_elapsed
	
	if (time_elapsed > Global.stats["longest_timer"]):
		Global.stats["longest_timer"] = time_elapsed
		
	get_tree().change_scene_to_file("res://main_menu.tscn")
