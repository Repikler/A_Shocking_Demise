extends Node2D
var attack = 0
var canAttack = false
var ded = false
@export var wall: PackedScene
@export var labseor: PackedScene
@export var HVwall: PackedScene
@export var skull: PackedScene
@onready var lasersfx = $"../LaserWOOOOSh"
@export var Dlaser: PackedScene
@onready var isDead = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if canAttack == true and ded == false and isDead == false:
		attack = randi_range(1, 5)
		if attack == 1:
			var new_attack = wall.instantiate()
			new_attack.rotation = 0
			new_attack.global_position= $"../bigBoss".position
			new_attack.visible=true;
			get_tree().root.add_child(new_attack)
			canAttack = false
			await get_tree().create_timer(1.5).timeout	
			canAttack = true	
		if attack == 2:
			var new_attack  = labseor.instantiate()
			new_attack.rotation = 0
			new_attack.global_position= $"../bigBoss".position
			new_attack.visible=true;
			get_tree().root.add_child(new_attack)
			canAttack = false
			lasersfx.play()
			await get_tree().create_timer(2).timeout
			new_attack.queue_free()	
			canAttack = true	
		if attack == 3:
			var new_attack = HVwall.instantiate()
			new_attack.rotation = 0
			new_attack.rotation = 0
			new_attack.global_position= $"../bigBoss".position
			new_attack.visible=true;
			get_tree().root.add_child(new_attack)
			canAttack = false
			await get_tree().create_timer(1.5).timeout	
			canAttack = true	
		if attack == 4:
			var new_skull = skull.instantiate()
			new_skull.rotation = randf_range(0,6)
			new_skull.global_position= $"../bigBoss".position
			new_skull.visible=true;
			new_skull.scale = Vector2(2.0, 2.0)
			get_tree().root.add_child(new_skull)
			canAttack = false
			await get_tree().create_timer(0.5).timeout	
			canAttack = true	
		if attack == 5:
			var new_attack = Dlaser.instantiate()
			new_attack.rotation = 0
			new_attack.global_position= $"../bigBoss".position
			new_attack.visible=true;
			get_tree().root.add_child(new_attack)
			canAttack = false
			lasersfx.play()
			await get_tree().create_timer(2).timeout
			new_attack.queue_free()	
			canAttack = true	
func theHeavyDied():
	ded = true
		
		
func _startAttacks():
	canAttack = true
func _playerdied():
	isDead = true
