extends Area2D

signal reached

var time := 0.0
var triggered := false


func _ready() -> void:
	add_to_group("goal")
	body_entered.connect(_on_body_entered)


func _process(delta: float) -> void:
	time += delta
	queue_redraw()


func _on_body_entered(body: Node2D) -> void:
	if triggered:
		return
	if body is CharacterBody2D:
		triggered = true
		reached.emit()


func _draw() -> void:
	# Tanko
	draw_line(Vector2(0, -60), Vector2(0, 24), Color(0.95, 0.95, 0.95), 3.0)
	# Lippu heiluu sin()-funktiolla
	var wave: float = sin(time * 3.0) * 6.0
	var pts := PackedVector2Array([
		Vector2(0, -55),
		Vector2(36.0 + wave, -42),
		Vector2(0, -30),
	])
	draw_colored_polygon(pts, Color(0.3, 0.85, 0.45))
