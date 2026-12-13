extends Area2D
var health = 50
var oneShot = false
@onready var label = $"../CanvasLayer/Label"
@onready var timer: Timer = $"../IFrames"
@onready var anim = $"../AnimationPlayer"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if health <= 0 and oneShot == false:
		anim.play("new_animation")	
		oneShot = true





 
	
	


func _on_area_shape_entered(_area_rid: RID, _area: Area2D, _area_shape_index: int, _local_shape_index: int) -> void:
	if _area.is_in_group("PlayerAttacks"):	
		if  health > 1:
			health = health - 1
			print(health)

		elif health == 1:
			health = health - 1
			print(health)
