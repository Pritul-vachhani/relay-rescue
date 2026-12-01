extends Control
## UI adapter: collects intent, renders the model and records observable actions.

var model := RescueModel.new()
var session := RescueSessionLog.new()
var cells: Array[Button] = []
var status: Label
var feedback: Label
var forecast: Label
var advanced := true
var direction_buttons: Dictionary = {}

func _ready() -> void:
	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for side in ["left", "right", "top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 24)
	add_child(margin)
	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 12)
	margin.add_child(layout)
	var title := Label.new()
	title.text = "RELAY RESCUE  /  Storm corridor"
	title.add_theme_font_size_override("font_size", 30)
	layout.add_child(title)
	var help := Label.new()
	help.text = "Reach both SOS stations, then return to BASE within 38 turns. Base refills energy.\nMove costs 1; entering or waiting in an active storm costs 3. Undo lets you revise a plan."
	layout.add_child(help)
	status = Label.new()
	status.add_theme_font_size_override("font_size", 23)
	layout.add_child(status)
	var body := HBoxContainer.new()
	body.add_theme_constant_override("separation", 20)
	layout.add_child(body)
	var grid := GridContainer.new()
	grid.columns = RescueModel.SIZE.x
	body.add_child(grid)
	for y in RescueModel.SIZE.y:
		for x in RescueModel.SIZE.x:
			var cell := Button.new()
			cell.custom_minimum_size = Vector2(104, 76)
			cell.focus_mode = Control.FOCUS_NONE
			cell.pressed.connect(_select_cell.bind(Vector2i(x, y)))
			grid.add_child(cell)
			cells.append(cell)
	var panel := VBoxContainer.new()
	panel.custom_minimum_size.x = 340
	panel.add_theme_constant_override("separation", 10)
	body.add_child(panel)
	forecast = Label.new()
	forecast.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	panel.add_child(forecast)
	for pair in [["up", "↑ Move north  (W / ↑)"], ["left", "← Move west  (A / ←)"],
		["down", "↓ Move south  (S / ↓)"], ["right", "→ Move east  (D / →)"], ["wait", "Wait one turn  (Space)"]]:
		var button := _button(panel, pair[1], _act.bind(pair[0]))
		direction_buttons[pair[0]] = button
	_button(panel, "Undo  (Z)", _undo)
	_button(panel, "Restart mission  (R)", _restart)
	_button(panel, "Save anonymous session log", _save_log)
	var mode := CheckButton.new()
	mode.text = "Show action cost forecasts"
	mode.button_pressed = advanced
	mode.toggled.connect(func(value: bool):
		advanced = value
		session.record("forecast_on" if value else "forecast_off", true, model)
		_render())
	panel.add_child(mode)
	feedback = Label.new()
	feedback.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	feedback.custom_minimum_size.y = 58
	layout.add_child(feedback)
	var legend := Label.new()
	legend.text = "YOU = rescue drone    SOS = survivor    SAFE = collected    # = debris\nSTORM! = active now    Map clicks: adjacent cells move; your cell waits. Keyboard also works."
	layout.add_child(legend)
	feedback.text = "Plan a route through the top and bottom passages. The storm cycles every four turns."
	session.record("start", true, model)
	_render()
	if "--capture" in OS.get_cmdline_user_args():
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("res://evidence/gameplay.png")
		get_tree().quit()

func _button(parent: Node, text: String, callback: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size.y = 34
	button.pressed.connect(callback)
	parent.add_child(button)
	return button

func _select_cell(cell: Vector2i) -> void:
	for action in RescueModel.DIRECTIONS:
		if model.position + RescueModel.DIRECTIONS[action] == cell:
			_act(action)
			return
	feedback.text = "Choose an adjacent cell, or use the direction buttons."
	session.record("nonadjacent_click", false, model)

func _act(action: String) -> void:
	var rescued_before := model.rescued.size()
	var result := model.act(action)
	feedback.text = result.reason
	if result.ok:
		var details := "Spent %d energy%s." % [result.cost,
			" (storm on arrival)" if result.cost > 1 else ""]
		if model.rescued.size() > rescued_before:
			details += " Survivor rescued."
		if model.position == RescueModel.BASE:
			details += " Base refilled energy to %d." % model.energy
		feedback.text = details + " " + result.reason
	session.record(action, result.ok, model)
	_render()

func _undo() -> void:
	var accepted := model.undo()
	feedback.text = "Previous turn restored, including energy and rescues." if accepted else "Nothing to undo yet."
	session.record("undo", accepted, model)
	_render()

func _restart() -> void:
	model.reset()
	session.record("restart", true, model)
	feedback.text = "New mission. Energy, timer and survivors reset."
	_render()

func _save_log() -> void:
	var path := session.save("forecast" if advanced else "basic")
	feedback.text = "Saved: " + path if not path.is_empty() else "Could not save the log. Check folder access."

func _input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.pressed or event.echo:
		return
	var mapping := {KEY_W: "up", KEY_UP: "up", KEY_S: "down", KEY_DOWN: "down",
		KEY_A: "left", KEY_LEFT: "left", KEY_D: "right", KEY_RIGHT: "right", KEY_SPACE: "wait"}
	if event.keycode in mapping:
		_act(mapping[event.keycode])
	elif event.keycode == KEY_Z:
		_undo()
	elif event.keycode == KEY_R:
		_restart()
	else:
		return
	get_viewport().set_input_as_handled()

func _render() -> void:
	status.text = "ENERGY %d / %d     TURN %d / %d     RESCUED %d / 2     %s" % [
		model.energy, RescueModel.CAPACITY, model.turn, RescueModel.TURN_LIMIT,
		model.rescued.size(), model.state.to_upper()]
	forecast.text = "Storm column: 5\nNow: %s | Next turn: %s" % [
		"ACTIVE" if model.storm_at(Vector2i(4, 0), model.turn) else "clear",
		"ACTIVE" if model.storm_at(Vector2i(4, 0), model.turn + 1) else "clear"]
	for y in RescueModel.SIZE.y:
		for x in RescueModel.SIZE.x:
			var cell := Vector2i(x, y)
			var label := "·"
			var color := Color("23374d")
			if cell in RescueModel.WALLS:
				label = "# DEBRIS"
				color = Color("555563")
			elif cell == RescueModel.BASE:
				label = "BASE"
				color = Color("216c65")
			elif cell in RescueModel.PEOPLE:
				label = "SAFE" if cell in model.rescued else "SOS"
				color = Color("976d24")
			if model.storm_at(cell, model.turn):
				label += "\nSTORM!"
				color = Color("8d3d56")
			if cell == model.position:
				label = "YOU\n" + label
				color = Color("206cb0")
			var button := cells[y * RescueModel.SIZE.x + x]
			button.text = label
			var style := StyleBoxFlat.new()
			style.bg_color = color
			style.set_corner_radius_all(8)
			button.add_theme_stylebox_override("normal", style)
	for action in direction_buttons:
		var check := model.preview(action)
		var button: Button = direction_buttons[action]
		button.tooltip_text = check.reason
		if not button.has_meta("base_text"):
			button.set_meta("base_text", button.text)
		button.text = button.get_meta("base_text")
		if advanced:
			button.text += "  · " + (str(check.cost) + " energy" if check.ok else "blocked")
