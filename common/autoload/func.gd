extends Node

func read_json_file(file_path: String, fallback: Variant = {}) -> Variant:
	if not FileAccess.file_exists(file_path):
		return fallback
	
	var file := FileAccess.open(file_path, FileAccess.READ)
	if file == null:
		return fallback
	
	var data = JSON.parse_string(file.get_as_text())
	file.close()
	
	return data if data != null else fallback
