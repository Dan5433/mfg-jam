extends AudioStreamPlayer


@onready var progress_bar: ProgressBar = $"../ProgressBar"

var effect: AudioEffectRecord
var record_bus_id

func _ready() -> void:
	record_bus_id = AudioServer.get_bus_index("Record")
	effect = AudioServer.get_bus_effect(record_bus_id, 0)


func _process(delta: float) -> void:
	var db = (AudioServer.get_bus_peak_volume_left_db(record_bus_id, 0) + AudioServer.get_bus_peak_volume_right_db(record_bus_id, 0)) / 2.0
	progress_bar.value = db_to_linear(db) * progress_bar.max_value
