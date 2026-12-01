class_name RescueModel
extends RefCounted
## Turn-based simulation. The interface never owns energy, movement or outcomes.

const SIZE := Vector2i(6, 5)
const BASE := Vector2i(0, 2)
const WALLS := [Vector2i(2, 1), Vector2i(2, 2), Vector2i(2, 3)]
const PEOPLE := [Vector2i(4, 0), Vector2i(5, 4)]
const CAPACITY := 24
const TURN_LIMIT := 38
const DIRECTIONS := {"up": Vector2i.UP, "down": Vector2i.DOWN,
	"left": Vector2i.LEFT, "right": Vector2i.RIGHT, "wait": Vector2i.ZERO}

var position := BASE
var energy := CAPACITY
var turn := 0
var rescued: Array[Vector2i] = []
var state := "playing"
var history: Array[Dictionary] = []

func snapshot() -> Dictionary:
	return {"position": position, "energy": energy, "turn": turn,
		"rescued": rescued.duplicate(), "state": state}

func reset() -> void:
	position = BASE
	energy = CAPACITY
	turn = 0
	rescued.clear()
	history.clear()
	state = "playing"

func storm_at(cell: Vector2i, at_turn: int) -> bool:
	return cell.x == 4 and at_turn % 4 < 2

func preview(action: String) -> Dictionary:
	if state != "playing":
		return {"ok": false, "reason": "Mission ended. Undo or restart to try another route."}
	if not DIRECTIONS.has(action):
		return {"ok": false, "reason": "Unknown action."}
	var target: Vector2i = position + DIRECTIONS[action]
	if target.x < 0 or target.y < 0 or target.x >= SIZE.x or target.y >= SIZE.y:
		return {"ok": false, "reason": "Map edge: choose another direction."}
	if target in WALLS:
		return {"ok": false, "reason": "Blocked by debris. Use the top or bottom passage."}
	var cost := 1 + (2 if storm_at(target, turn + 1) else 0)
	if energy < cost:
		return {"ok": false, "reason": "Insufficient energy. Undo or restart to change your route."}
	return {"ok": true, "target": target, "cost": cost,
		"reason": "Cost %d energy; storm checked at next turn." % cost}

func act(action: String) -> Dictionary:
	var check := preview(action)
	if not check.ok:
		return check
	history.append(snapshot())
	position = check.target
	energy -= check.cost
	turn += 1
	if position in PEOPLE and position not in rescued:
		rescued.append(position)
	if position == BASE:
		energy = CAPACITY
	if rescued.size() == PEOPLE.size() and position == BASE:
		state = "won"
	elif turn >= TURN_LIMIT or energy == 0:
		state = "lost"
	return {"ok": true, "reason": "Mission complete!" if state == "won" else
		("Mission ended. Undo or restart." if state == "lost" else "Route updated."),
		"cost": check.cost}

func undo() -> bool:
	if history.is_empty():
		return false
	var previous: Dictionary = history.pop_back()
	position = previous.position
	energy = previous.energy
	turn = previous.turn
	rescued.assign(previous.rescued)
	state = previous.state
	return true
