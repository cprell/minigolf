extends Node2D


@export var hole_1: Node2D
@export var ball: RigidBody2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_hole(hole_1)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func start_hole(hole: Node2D) -> void:
	ball.global_position = hole.get_ball_spawn_position()
