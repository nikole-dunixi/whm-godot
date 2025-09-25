extends Node3D

@export var camera: Camera3D
@export var target: Node3D

func _ready() -> void:
	if camera and target:
		camera.look_at(target.position)

func _process(delta: float) -> void:
	rotate_y(1 * delta);
