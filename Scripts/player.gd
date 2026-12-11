extends CharacterBody2D
@export var speed = 400
@onready var anim = $AnimatedSprite2D
@onready var bullet = $"../../Node2D2/Area2D"
var health = 100
var reticle : CompressedTexture2D = preload("res://Assets/Sprites/Crosshair.png")
@onready var cooldown: Timer = $"../../IFrames"
func _ready() :
	Input.set_custom_mouse_cursor(reticle)

func get_input():
	var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_direction * speed
		

func _physics_process(_delta):
	if velocity.x > 0:
		anim.flip_h = true
	elif velocity.x < 0:
		anim.flip_h = false
	get_input()
	move_and_slide()
func _process(_delta: float) -> void:
	if Input.is_action_pressed("ui_left") or Input.is_action_pressed("ui_right") or Input.is_action_pressed("ui_up") or Input.is_action_pressed("ui_down"):
		anim.play("walk")
	else:
		anim.play("default")
	if Input.is_action_pressed("click") and cooldown.is_stopped():
		var new_bullet = bullet.duplicate()
		new_bullet.rotation = get_angle_to(get_global_mouse_position())+1.655
		new_bullet.global_position=global_position
		new_bullet.visible=true;
		get_tree().root.add_child(new_bullet)
		cooldown.start()
		print(cooldown.time_left)

	

	
