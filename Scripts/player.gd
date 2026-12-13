extends CharacterBody2D
@export var speed = 400
@onready var anim = $AnimatedSprite2D
@export var bullet: PackedScene 
@onready var timer: Timer = $"../../PlayerIframes"
var health = 1
@onready var Bigtimer: Timer = $"../../The Timer"
@onready var playerHit = $"../../playerHit"
@onready var bulletShoot = $"../../bulletShoot"
var reticle : CompressedTexture2D = preload("res://Assets/Sprites/Crosshair.png")
@onready var cooldown: Timer = $"../../IFrames"
@onready var timerDisplay = $"../../CanvasLayer/BigLabel"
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
	animSelect()
	move_and_slide()
	shoot()
func _process(_delta: float) -> void:
	var total_seconds: float = Bigtimer.time_left
	var minutes: int = int(total_seconds / 60.0)
	var seconds: int = int(total_seconds) % 60
	timerDisplay.text = "time left: " + "%02d:%02d" % [minutes, seconds]
	if health <= 0:
		anim.play("DED")
		set_physics_process(false)
		await get_tree().create_timer(3).timeout
		get_tree().change_scene_to_file("res://Scenes/g_gz.tscn")
		


func animSelect():
	if Input.is_action_pressed("ui_left") or Input.is_action_pressed("ui_right") or Input.is_action_pressed("ui_up") or Input.is_action_pressed("ui_down"):
		anim.play("walk")
	else:
		anim.play("default")

	
func shoot():
	if Input.is_action_pressed("click") and cooldown.is_stopped():
		var new_bullet = bullet.instantiate()
		new_bullet.global_position=global_position
		new_bullet.rotation = global_position.angle_to_point(get_global_mouse_position())
		new_bullet.visible=true;
		get_tree().root.add_child(new_bullet)
		bulletShoot.play()
		cooldown.start()
		print(cooldown.time_left)


func _on_area_2d_area_shape_entered(_area_rid: RID, _area: Area2D, _area_shape_index: int, _local_shape_index: int) -> void:
	if _area.is_in_group("EnemyAttacks") and timer.is_stopped():
		health = health - 1
		playerHit.play()
		timer.start()
		$"../../AnimationPlayer".play("YouDied")
		print(health)

		 


func _on_enemy_area_shape_entered(_area_rid: RID, area: Area2D, _area_shape_index: int, _local_shape_index: int) -> void:
	if area.is_in_group("playerAttacks"):
		area.queue_free()
func _endthebanger():
	$"../../P1Banger".stop()
	$"../../P2Banger".stop()
func _keepemcomin():
	$"../../P2Banger".play()
func _endgame():
	get_tree().change_scene_to_file("res://Scenes/YouWin.tscn")
	
