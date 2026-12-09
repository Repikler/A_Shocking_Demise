extends CharacterBody2D
@export var speed = 400
@onready var bullet = $"../../Node2D2/Area2D"
var health = 100
var reticle : CompressedTexture2D = preload("res://Assets/Sprites/Crosshair.png")
var cooldown = false
func _ready() :
	Input.set_custom_mouse_cursor(reticle)

func Acooldown():
	await get_tree().create_timer(1).timeout
	
	cooldown = false
func get_input():
	var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_direction * speed

func _physics_process(delta):
	get_input()
	move_and_slide()
func _process(delta: float) -> void:
	print(cooldown)
	if cooldown == false:  
		if Input.is_action_just_pressed("click"):
			cooldown = true
			var new_bullet = bullet.duplicate()
			new_bullet.rotation = get_angle_to(get_global_mouse_position())+1.655
			new_bullet.global_position=global_position
			new_bullet.visible=true;
			get_tree().root.add_child(new_bullet)
			print(cooldown)
	if cooldown == true:
		Acooldown() 

	
