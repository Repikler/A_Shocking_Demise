extends Node2D
var canAttack = true
var attack = 0
@onready var skull = $"../Node2D3/DemonSkull"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if canAttack == true:
		attack = randi_range(1, 1)
		if attack == 1:
			var new_skull = skull.duplicate()
			new_skull.rotation = randf_range(0,6)
			new_skull.global_position= $"../Enemy".position
			new_skull.visible=true;
			get_tree().root.add_child(new_skull)
			canAttack = false
			await get_tree().create_timer(0.5).timeout	
			canAttack = true	
