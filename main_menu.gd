extends Control


@onready var total_time = $mainContainer/MarginContainer5/Total
@onready var previous_time = $mainContainer/MarginContainer4/Previous
const STATS_MENU = preload("res://stats_menu.tscn") 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_times()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_start_pressed() -> void:
	$mainContainer/MarginContainer2/Start.visible = false
	$mainContainer/MarginContainer2/time_screen.visible = true


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_stats_pressed() -> void:
	var stats_menu_inst = STATS_MENU.instantiate()
	add_child(stats_menu_inst)

func on_timer_stopped() -> void:
	$mainContainer/MarginContainer2/time_screen.visible = false
	$mainContainer/MarginContainer2/Start.visible = true
	update_times()

func update_times() -> void:
	previous_time.clear()
	previous_time.add_text("Previous Time:" + "\n" + Global.get_formated_time(Global.stats["previous"]))
	total_time.clear()
	total_time.add_text("Total Time:" + "\n" + Global.get_formated_time(Global.stats["total"]))
