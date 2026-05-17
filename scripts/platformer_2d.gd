extends Node2D

@onready var coin_label: Label = $UI/CoinLabel
@onready var win_panel: Control = $UI/WinPanel
@onready var win_label: Label = $UI/WinPanel/Center/Box/Label

var total_coins := 0
var collected := 0
var won := false


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS  # tason skripti reagoi syötteisiin myös pause:n aikana

	var coins := get_tree().get_nodes_in_group("coins")
	total_coins = coins.size()
	for c in coins:
		c.collected.connect(_on_coin_collected)

	var goal := get_tree().get_first_node_in_group("goal")
	if goal:
		goal.reached.connect(_on_goal_reached)

	win_panel.visible = false
	_update_ui()


func _on_coin_collected() -> void:
	collected += 1
	_update_ui()


func _on_goal_reached() -> void:
	if won:
		return
	won = true
	win_label.text = "Maalissa!\nKolikot: %d / %d\n\nR = uudelleen\nESC = valikkoon" % [collected, total_coins]
	win_panel.visible = true
	get_tree().paused = true


func _update_ui() -> void:
	coin_label.text = "Kolikot: %d / %d" % [collected, total_coins]


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_ESCAPE:
			get_tree().paused = false
			get_tree().change_scene_to_file("res://scenes/menu.tscn")
		elif event.keycode == KEY_R:
			get_tree().paused = false
			get_tree().reload_current_scene()
