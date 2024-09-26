extends Node



var chart_data = {}

var data_file_path : String


#func _ready():
#	load_chart_data("res://ChartData/DATA1.json")
#	print(data_file_path)
#
#	chart_data = load_chart_data("res://ChartData/DATA1.json")
	
func load_chart_data(file_path : String):
	#data_file_path = ProjectSettings.globalize_path(file_path)
	data_file_path = file_path
	
	print("heel")
	if FileAccess.file_exists(data_file_path):
		
		var data_file = FileAccess.open(data_file_path, FileAccess.READ)
		var parsed_result = JSON.parse_string(data_file.get_as_text())
		
		print("eheela1")
		
		if parsed_result is Dictionary:
			print("success")
			return parsed_result
		
			
			
		else:
			print("not dic")
			
			
	else:
		print("file not avail")
