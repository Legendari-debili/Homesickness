extends CharacterBody2D
class_name Player

func _init() -> void:
	print("Initialized player")

var jump_velocity: int = 30
var speed: int = 50
var lost_ep_per_bounce: int = 1
var launch_loss_coefficient: int = 2
var lost_ep_per_launch: int = lost_ep_per_bounce * launch_loss_coefficient
