extends SceneTree

var checks := 0
var failures: Array[String] = []
const WIN_ROUTE := ["up", "up", "right", "right", "right", "right", "right",
	"down", "down", "down", "down", "left", "left", "left", "left", "left", "up", "up"]

func expect(condition: bool, description: String) -> void:
	checks += 1
	if not condition:
		failures.append(description)
		print("FAIL: ", description)

func _initialize() -> void:
	var m := RescueModel.new()
	var initial := m.snapshot()
	expect(not m.act("teleport").ok, "Reject unknown actions")
	expect(not m.act("left").ok, "Reject map boundary")
	expect(m.snapshot() == initial, "Rejected inputs do not alter state")
	expect(not m.undo(), "Empty undo returns false")
	m.act("right")
	var before_wall := m.snapshot()
	expect(not m.act("right").ok, "Debris blocks movement")
	expect(m.snapshot() == before_wall, "Wall collision preserves energy and turn")
	expect(m.undo(), "Undo accepted action")
	expect(m.snapshot() == initial, "Undo restores complete state")
	expect(m.history.is_empty(), "Undo removes consumed history")
	for action in WIN_ROUTE:
		expect(m.act(action).ok, "Winning route accepts " + action)
	expect(m.state == "won", "Both survivors and return to base win")
	expect(m.turn == 18, "Reference route takes eighteen turns")
	expect(m.rescued.size() == 2, "Both survivors collected exactly once")
	expect(m.energy == RescueModel.CAPACITY, "Base replenishes energy")
	var win := m.snapshot()
	expect(not m.act("wait").ok and m.snapshot() == win, "Win is terminal until undo/restart")
	expect(m.undo() and m.state == "playing", "Undo exits terminal win")
	expect(m.act("up").ok and m.state == "won", "Replaying final action restores win")
	m.reset()
	expect(m.snapshot() == initial and m.history.is_empty(), "Reset clears all state/history")
	m.position = Vector2i(3, 0)
	m.turn = 0
	expect(m.preview("right").cost == 3, "Entering next-turn storm costs three")
	m.turn = 1
	expect(m.preview("right").cost == 1, "Forecast uses arrival turn, not current turn")
	m.energy = 0
	var empty := m.snapshot()
	expect(not m.act("right").ok and m.snapshot() == empty, "Insufficient energy is atomic")
	m.reset()
	m.position = Vector2i(1, 0)
	m.energy = 1
	m.act("right")
	expect(m.state == "lost" and m.energy == 0, "Last energy away from base ends mission")
	expect(m.undo() and m.energy == 1 and m.state == "playing", "Undo recovers exhausted state")
	m.reset()
	for i in RescueModel.TURN_LIMIT:
		m.act("wait")
	expect(m.state == "lost" and m.turn == 38, "Waiting at base cannot bypass deadline")
	m.reset()
	for action in WIN_ROUTE.slice(0, 6):
		m.act(action)
	expect(m.rescued.size() == 1, "Arrival collects survivor")
	m.undo()
	expect(m.rescued.is_empty(), "Undo also restores survivor state")
	m.act("right")
	expect(m.rescued.size() == 1, "Replay does not duplicate survivor")
	var copy := m.snapshot()
	copy.rescued.clear()
	expect(m.rescued.size() == 1, "Snapshots do not alias live rescued array")
	var log := RescueSessionLog.new()
	log.record("test", true, m)
	var path := log.save("automated")
	expect(not path.is_empty() and FileAccess.file_exists(path), "Session log writes successfully")
	if not path.is_empty():
		var saved = JSON.parse_string(FileAccess.get_file_as_string(path))
		expect(saved.events.size() == 1 and saved.events[0].action == "test", "Log roundtrip preserves event")
		DirAccess.remove_absolute(path)
	var report := {"checks": checks, "failures": failures, "engine": Engine.get_version_info().string,
		"route": WIN_ROUTE, "expected_turns": 18, "automated": true}
	var file := FileAccess.open("res://evidence/test-results.json", FileAccess.WRITE)
	file.store_string(JSON.stringify(report, "\t"))
	print("CHECKS: %d; FAILURES: %d" % [checks, failures.size()])
	quit(0 if failures.is_empty() else 1)
