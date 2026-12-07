class_name ObjectCreator
extends Node
@export var create_scene : PackedScene
@export var action : StringName
@export var instance_parent : Node2D

func try_create(p_source : PackedScene) -> Node2D:
	var instance : Node2D = p_source.instantiate()
	instance_parent.add_child(instance)
	var create_position = instance.get_global_mouse_position()
	instance.global_position = create_position
	
	return instance
# Called when the node enters the scene tree for the first time.
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(action):
		try_create(create_scene)
