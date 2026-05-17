extends Node3D

const SWING_DUR := 0.28
const REST_ROTATION := Vector3(-0.2, 0.0, 0.0)
const PEAK_ROTATION_DELTA := Vector3(-1.5, -0.3, 0.0)

@onready var hitbox: Area3D = $Hitbox

var is_swinging := false
var swing_time := 0.0
var already_hit: Array = []


func _ready() -> void:
	rotation = REST_ROTATION


func swing() -> void:
	if is_swinging:
		return
	is_swinging = true
	swing_time = 0.0
	already_hit.clear()


func _process(delta: float) -> void:
	if not is_swinging:
		return

	swing_time += delta
	var t: float = clamp(swing_time / SWING_DUR, 0.0, 1.0)
	# sin(t*PI) tuottaa 0 -> 1 -> 0 -kaaren, joka näyttää miekan heilahdukselta.
	var pulse: float = sin(t * PI)
	rotation = REST_ROTATION + PEAK_ROTATION_DELTA * pulse

	# Iskuvaihe heilahduksen keskellä – tarkistetaan osumat vain tällöin.
	if t > 0.25 and t < 0.7:
		for body in hitbox.get_overlapping_bodies():
			if body in already_hit:
				continue
			if body.is_in_group("destructible") and body.has_method("destroy"):
				already_hit.append(body)
				body.destroy()

	if t >= 1.0:
		is_swinging = false
		rotation = REST_ROTATION
