extends Node2D
var canAttack = false
var theHeavyIsDead = false
var attack = 0
var mogus = false
@onready var bigTimer = $"../The Timer"
@onready var skull = $"../Node2D3/DemonSkull"
var isStarted = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if bigTimer.is_stopped() and isStarted == true:
		get_tree().change_scene_to_file("res://Scenes/g_gz.tscn")
	if canAttack == true and theHeavyIsDead == false:
		attack = randi_range(1, 1)
		if attack == 1:
			var new_skull = skull.duplicate()
			new_skull.rotation = randf_range(0,6)
			new_skull.global_position= $"../Enemy".position
			new_skull.visible=true;
			get_tree().root.add_child(new_skull)
			canAttack = false
			await get_tree().create_timer(0.15).timeout	
			canAttack = true	


func _on_start_area_shape_entered(_area_rid: RID, _area: Area2D, _area_shape_index: int, _local_shape_index: int) -> void:
	if _area.is_in_group("player") and mogus == false:
		$"../P1Banger".play()
		canAttack = true
		bigTimer.start()
		isStarted = true
		mogus = true
func _theHeavyIsVeryDead():
	theHeavyIsDead = true
func _theHeavyFinallyDied():
	bigTimer.paused = true
