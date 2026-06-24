extends Node

const key = "CongratzYouGotTheSaveKey"
const save_file_name: String = "user://gamedata.dat"
const default_dictionary: Dictionary = {"total": 0.0,"previous": 0.0, "number_of_timers": 0, "longest_timer": 0.0}

func save_data(data:Dictionary) -> void:
	var save_file: FileAccess = FileAccess.open_encrypted_with_pass(save_file_name, FileAccess.WRITE, key)
	if save_file == null:
		push_error("Error Saving File")
		return
	
	var json_string = (JSON.stringify(data))
	
	
	save_file.store_line(json_string)
	save_file.close()
	
func load_data() -> Dictionary:
	if FileAccess.file_exists(save_file_name):
		var save_file: FileAccess = FileAccess.open_encrypted_with_pass(save_file_name, FileAccess.READ, key)
		if save_file == null:
			push_error("Error Reading File")
			return default_dictionary
		
		var json = JSON.new()
		
		var string_data: String = save_file.get_line()
		if json.parse(string_data) == OK:
			var data: Dictionary = json.get_data()
			save_file.close()
			return data
		else:
			push_error("Corrupted Data")
	return default_dictionary
