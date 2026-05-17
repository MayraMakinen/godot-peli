extends Area2D

signal collected

var time := 0.0
var collected_flag := false


func _ready() -> void:
	add_to_group("coins")
	body_entered.connect(_on_body_entered)


func _process(delta: float) -> void:
	time += delta
	queue_redraw()


func _on_body_entered(body: Node2D) -> void:
	if collected_flag:
		return
	if body is CharacterBody2D:
		collected_flag = true
		collected.emit()
		queue_free()


func _draw() -> void:
	# Pyörivä kolikko: vaaka-akseli pulssaa cos()-funktiolla, näyttää siltä että kolikko pyörii.
	var scale_x: float = max(abs(cos(time * 3.0)), 0.18)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(scale_x, 1.0))
	draw_circle(Vector2.ZERO, 10.0, Color(1.0, 0.85, 0.2))
	draw_arc(Vector2.ZERO, 10.0, 0.0, TAU, 32, Color(0.65, 0.45, 0.05), 2.0, true)
