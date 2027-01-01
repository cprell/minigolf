extends Node2D

@export var ball_spawn: Marker2D


func get_ball_spawn_position() -> Vector2:
	return ball_spawn.global_position
