extends SceneTree

var failures: Array[String] = []

func _initialize() -> void:
	call_deferred("run")

func run() -> void:
	var scene = load("res://main.tscn").instantiate()
	root.add_child(scene)
	await process_frame
	scene.direction_buttons["right"].emit_signal("pressed")
	if scene.model.position != Vector2i(1, 2):
		failures.append("Button does not dispatch movement")
	scene.direction_buttons["right"].grab_focus()
	var key := InputEventKey.new()
	key.keycode = KEY_UP
	key.pressed = true
	Input.parse_input_event(key)
	await process_frame
	if scene.model.position != Vector2i(1, 1) or scene.model.turn != 2:
		failures.append("Keyboard after mouse focus must move exactly once")
	scene._restart()
	scene._act("left")
	if not "Map edge" in scene.feedback.text or scene.model.turn != 0:
		failures.append("Invalid input needs feedback without advancing")
	var route = load("res://tests/run_tests.gd").WIN_ROUTE
	for action in route:
		scene._act(action)
		await process_frame
	if scene.model.state != "won" or not "WON" in scene.status.text:
		failures.append("Winning route not reflected in UI")
	scene._undo()
	if scene.model.state != "playing":
		failures.append("Undo must reopen won mission")
	scene._act("up")
	await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png("res://evidence/win.png")
	var bounds: Rect2 = scene.feedback.get_global_rect()
	if bounds.end.y > root.get_visible_rect().end.y:
		failures.append("Feedback extends beyond viewport")
	scene._restart()
	await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png("res://evidence/gameplay.png")
	var file := FileAccess.open("res://evidence/ui-results.json", FileAccess.WRITE)
	file.store_string(JSON.stringify({"failures": failures, "feedback_bottom": bounds.end.y,
		"viewport_bottom": root.get_visible_rect().end.y,
		"scope": "button dispatch, focused keyboard input, rejection feedback, win, undo, restart, layout"}, "\t"))
	print("UI FAILURES: ", failures)
	quit(0 if failures.is_empty() else 1)
