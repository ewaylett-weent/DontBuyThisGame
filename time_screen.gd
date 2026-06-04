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
	label.add_text(str(time_elapsed).pad_decimals(2))


func _on_quit_button_pressed() -> void:
	Global.previous_time = time_elapsed
	Global.total_time += time_elapsed
	get_tree().change_scene_to_file("res://main_menu.tscn")
