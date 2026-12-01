extends SceneTree
## Scripted persona scenarios, not a real participant session.
var checks: Array[Dictionary] = []
func check(value: bool, description: String) -> void:
	checks.append({"scenario": description, "passed": value})
func _initialize() -> void:
	call_deferred("run")
func run() -> void:
	var scene = load("res://main.tscn").instantiate()
	root.add_child(scene)
	await process_frame
	scene._act("left")
	check(scene.model.turn == 0 and "Map edge" in scene.feedback.text, "Ehab tries a map boundary")
	scene._act("right")
	scene._act("right")
	check(scene.model.turn == 1 and "debris" in scene.feedback.text, "Ehab tries debris")
	scene._restart()
	for action in ["up", "up", "right", "right", "right", "wait", "wait", "right"]:
		scene._act(action)
	check(scene.model.turn == 8 and scene.model.energy == 14, "Storm arrival costs three on turn eight")
	check("Spent 3 energy" in scene.feedback.text and "storm" in scene.feedback.text, "Receipt explains actual storm cost")
	check("Survivor rescued" in scene.feedback.text, "Receipt confirms survivor collection")
	var receipt: String = scene.feedback.text
	scene._undo()
	check(scene.model.turn == 7 and scene.model.energy == 17 and scene.model.rescued.is_empty(), "Ehab undoes storm rescue atomically")
	scene._act("right")
	check(scene.model.energy == 14 and scene.model.rescued.size() == 1, "Ehab replays without duplicate rescue")
	await process_frame
	await RenderingServer.frame_post_draw
	var suffix := "before" if "--before" in OS.get_cmdline_user_args() else "after"
	root.get_texture().get_image().save_png("res://evidence/ehab-" + suffix + ".png")
	check(scene.feedback.get_global_rect().end.y <= root.get_visible_rect().end.y, "Receipt stays within viewport")
	scene._restart()
	for action in load("res://tests/run_tests.gd").WIN_ROUTE:
		scene._act(action)
	check(scene.model.state == "won" and scene.model.turn == 18, "Ehab reference route wins in eighteen turns")
	check("Base refilled" in scene.feedback.text, "Receipt explains refilled energy on return")
	scene._restart()
	for i in 38:
		scene._act("wait")
	check(scene.model.state == "lost", "Deadline ends base waiting")
	scene._undo()
	check(scene.model.state == "playing" and scene.model.turn == 37, "Undo recovers deadline loss")
	var failures := 0
	for item in checks:
		if not item.passed:
			failures += 1
	var report := {"kind": "automated persona scenarios", "persona": "Ehab (fictional)",
		"human_participants": 0, "checks": checks, "failures": failures, "storm_receipt": receipt}
	var file := FileAccess.open("res://evidence/ehab-" + suffix + ".json", FileAccess.WRITE)
	file.store_string(JSON.stringify(report, "\t"))
	print("EHAB SCRIPTED CHECKS: ", checks.size(), "; FAILURES: ", failures)
	quit(0 if failures == 0 else 1)
