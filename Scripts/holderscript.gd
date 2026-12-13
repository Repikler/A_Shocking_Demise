extends Area2D
var speed = 1000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var forward_direction = Vector2(0, -1).rotated(rotation)
	position += forward_direction * speed * delta


func _on_area_entered(_area: Area2D) -> void:
	if not _area.is_in_group("player"):
		await get_tree().create_timer(.05).timeout
		queue_free()
