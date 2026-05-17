extends Node3D

@onready var crystal_label: Label = $UI/CrystalLabel
@onready var win_panel: Control = $UI/WinPanel
@onready var win_label: Label = $UI/WinPanel/Center/Box/Label

var total_crystals := 0
var destroyed_count := 0
var won := false


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

	var crystals := get_tree().get_nodes_in_group("crystals")
	total_crystals = crystals.size()
	for c in crystals:
		c.destroyed.connect(_on_crystal_destroyed)

	win_panel.visible = false
	_update_ui()


func _on_crystal_destroyed() -> void:
	destroyed_count += 1
	_update_ui()
	if destroyed_count >= total_crystals and not won:
		_win()


func _update_ui() -> void:
	crystal_label.text = "Kristallit: %d / %d" % [destroyed_count, total_crystals]


func _win() -> void:
	won = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	win_label.text = "Sankari!\nKaikki kristallit tuhottu.\n\nR = uudelleen\nESC = valikkoon"
	win_panel.visible = true
	get_tree().paused = true


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_ESCAPE:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			get_tree().paused = false
			get_tree().change_scene_to_file("res://scenes/menu.tscn")
		elif event.keycode == KEY_R:
			get_tree().paused = false
			get_tree().reload_current_scene()
