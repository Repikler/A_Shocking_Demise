extends Area2D
var health = 10
var isIframe = false
@onready var label = $"../Label"
@onready var timer: Timer = $"../IFrames"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if health <= 0:
		get_tree().change_scene_to_file("res://Scenes/startGame.tscn")
	if isIframe == true:
		gulpin()
	label.text = str(health)
func gulpin():
	await get_tree().create_timer(.5).timeout
	isIframe = false



 
	
	


func _on_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	if isIframe == false and health > 1:
		health = health - 1
		isIframe = true
	elif isIframe == false and health == 1:
		health = health - 1
