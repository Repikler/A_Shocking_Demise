extends Area2D
var health = 300
var phase2 = false
@onready var anim = $"../../AnimationPlayer"
@onready var label = $"../../Label2"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if health <= 0:
		anim.play("Finale")
		


func _on_area_shape_entered(_area_rid: RID, _area: Area2D, _area_shape_index: int, _local_shape_index: int) -> void:
	if _area.is_in_group("PlayerAttacks") and phase2 == true:
		health = health - 1
		
func _p2():
	phase2 = true
