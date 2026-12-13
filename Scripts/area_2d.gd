extends Area2D
var health = 100
var oneShot = false
var isIframe = false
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
	if isIframe == true:
		gulpin()

func gulpin():
	await get_tree().create_timer(.5).timeout
	isIframe = false



 
	
	


func _on_area_shape_entered(_area_rid: RID, _area: Area2D, _area_shape_index: int, _local_shape_index: int) -> void:
	if _area.is_in_group("PlayerAttacks"):	
		if isIframe == false and health > 1:
			health = health - 1
			isIframe = true
		elif isIframe == false and health == 1:
			health = health - 1


func _on_boss_area_2d_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	pass # Replace with function body.
