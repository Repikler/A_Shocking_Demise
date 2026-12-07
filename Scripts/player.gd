extends CharacterBody2D
@export var speed = 400
var health = 100
var reticle : CompressedTexture2D = preload("res://Assets/Sprites/Crosshair.png")
func _ready() :
	Input.set_custom_mouse_cursor(reticle)


func get_input():
	var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_direction * speed

func _physics_process(delta):
	get_input()
	move_and_slide()
