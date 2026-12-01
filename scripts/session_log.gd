class_name RescueSessionLog
extends RefCounted
## Anonymous local events. No names, identifiers or network communication.

var events: Array[Dictionary] = []
var start_ms := Time.get_ticks_msec()

func record(action: String, accepted: bool, model: RescueModel) -> void:
	events.append({"elapsed_ms": Time.get_ticks_msec() - start_ms,
		"action": action, "accepted": accepted, "turn": model.turn,
		"energy": model.energy, "rescued": model.rescued.size(), "state": model.state})

func save(variant: String) -> String:
	var path := "user://session_%s_%s.json" % [Time.get_unix_time_from_system(), variant]
	var file := FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		return ""
	file.store_string(JSON.stringify({"variant": variant, "events": events}, "\t"))
	return ProjectSettings.globalize_path(path)
