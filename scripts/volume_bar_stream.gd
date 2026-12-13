extends AudioStreamPlayer


@export var volume_bar: ProgressBar

var record_bus_id


func _ready() -> void:
	record_bus_id = AudioServer.get_bus_index("Record")
	
	# wait so hardware stream doesnt bug out
	await get_tree().create_timer(0.05).timeout
	play()


func _process(delta: float) -> void:
	var left_db = AudioServer.get_bus_peak_volume_left_db(record_bus_id, 0)
	var right_db = AudioServer.get_bus_peak_volume_right_db(record_bus_id, 0)
	var average_db := (db_to_linear(left_db) + db_to_linear(right_db)) / 2.0
	volume_bar.value = average_db * volume_bar.max_value
