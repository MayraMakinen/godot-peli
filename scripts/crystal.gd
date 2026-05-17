extends StaticBody3D

signal destroyed

var dying := false
var spin_speed := 0.8


func _ready() -> void:
	add_to_group("destructible")
	add_to_group("crystals")


func _process(delta: float) -> void:
	if not dying:
		rotate_y(spin_speed * delta)


func destroy() -> void:
	if dying:
		return
	dying = true
	destroyed.emit()

	# Pieni "räjähdys": kasvaa hieman, pyörähtää ja häipyy.
	var tween := create_tween().set_parallel(true)
	tween.tween_property(self, "scale", Vector3(1.4, 1.4, 1.4), 0.12)
	tween.tween_property(self, "rotation:y", rotation.y + TAU, 0.25)
	tween.chain().tween_property(self, "scale", Vector3.ZERO, 0.18)
	tween.chain().tween_callback(queue_free)
