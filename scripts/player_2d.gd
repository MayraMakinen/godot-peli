extends CharacterBody2D

const SPEED := 260.0
const JUMP_VELOCITY := -560.0
const COYOTE_TIME := 0.10   # kuinka kauan voi vielä hypätä reunalta pudottuaan
const JUMP_BUFFER := 0.12   # ennen maahantuloa painettu hyppy tallennetaan tämän ajan

var facing := 1
var coyote_timer := 0.0
var jump_buffer_timer := 0.0
var spawn_position := Vector2.ZERO


func _ready() -> void:
	spawn_position = global_position


func _physics_process(delta: float) -> void:
	# Painovoima + coyote-ajastin
	if is_on_floor():
		coyote_timer = COYOTE_TIME
	else:
		velocity += get_gravity() * delta
		coyote_timer -= delta

	# Hyppypuskuri: Space tallentuu hetkeksi, jolloin hyppy laukeaa heti kun jalat osuvat maahan
	if Input.is_action_just_pressed("jump"):
		jump_buffer_timer = JUMP_BUFFER
	else:
		jump_buffer_timer -= delta

	if jump_buffer_timer > 0.0 and coyote_timer > 0.0:
		velocity.y = JUMP_VELOCITY
		jump_buffer_timer = 0.0
		coyote_timer = 0.0

	# Vaakaliike + suunta silmille
	var direction := Input.get_axis("move_left", "move_right")
	if direction != 0.0:
		velocity.x = direction * SPEED
		facing = 1 if direction > 0.0 else -1
	else:
		velocity.x = move_toward(velocity.x, 0.0, SPEED)

	move_and_slide()
	queue_redraw()

	# Putoaminen alas pelialueelta -> respawn alkuun
	if global_position.y > 900.0:
		respawn()


func respawn() -> void:
	global_position = spawn_position
	velocity = Vector2.ZERO


func _draw() -> void:
	# Vartalo
	var body_col := Color(0.95, 0.62, 0.2)
	var edge_col := Color(0.55, 0.32, 0.08)
	draw_circle(Vector2.ZERO, 20.0, body_col)
	draw_arc(Vector2.ZERO, 20.0, 0.0, TAU, 48, edge_col, 2.0, true)

	# Silmät – katsovat liikkumissuuntaan
	var f := float(facing)
	var eye_y := -4.0
	var eye_l := Vector2(-6.0 + f * 3.0, eye_y)
	var eye_r := Vector2(6.0 + f * 3.0, eye_y)
	draw_circle(eye_l, 4.0, Color(1, 1, 1))
	draw_circle(eye_r, 4.0, Color(1, 1, 1))
	draw_circle(eye_l + Vector2(f * 1.5, 0.0), 2.0, Color(0.1, 0.12, 0.18))
	draw_circle(eye_r + Vector2(f * 1.5, 0.0), 2.0, Color(0.1, 0.12, 0.18))

	# Suu (pieni hymy)
	draw_arc(Vector2(f * 2.0, 4.0), 5.0, 0.2, PI - 0.2, 16, Color(0.2, 0.1, 0.05), 2.0, true)
