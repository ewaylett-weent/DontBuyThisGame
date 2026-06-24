extends Control

@onready var total_time = $VBoxContainer/MarginContainer5/Total
@onready var previous_time = $VBoxContainer/MarginContainer4/Previous

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	previous_time.clear()
	previous_time.add_text("Previous Time:" + "\n" + str(Global.stats["previous"]).pad_decimals(2))
	total_time.clear()
	total_time.add_text("Total Time:" + "\n" + str(Global.stats["total"]).pad_decimals(2))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://time_screen.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_stats_pressed() -> void:
	#open stats menu
	pass # Replace with function body.
