extends AudioStreamPlayer


@onready var progress_bar: ProgressBar = $"../MarginContainer/VBox/ProgressBar"

var effect: AudioEffectRecord
var record_bus_id


func _ready() -> void:
	record_bus_id = AudioServer.get_bus_index("Record")
	effect = AudioServer.get_bus_effect(record_bus_id, 0)


func _process(delta: float) -> void:
	var left_db = AudioServer.get_bus_peak_volume_left_db(record_bus_id, 0)
	var right_db = AudioServer.get_bus_peak_volume_right_db(record_bus_id, 0)
	var average_db := (db_to_linear(left_db) + db_to_linear(right_db)) / 2.0
	progress_bar.value = average_db * progress_bar.max_value
