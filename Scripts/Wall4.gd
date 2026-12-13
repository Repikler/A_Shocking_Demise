extends Area2D
var speed = 400


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var forward_direction = Vector2(0, -1).rotated(-90)
	position += forward_direction * speed * delta


# Called when the node enters the scene tree for the first time.
