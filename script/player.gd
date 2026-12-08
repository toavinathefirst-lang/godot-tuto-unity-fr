extends Area2D

@export var speed = 400
var SCREEN_SIZE


func _ready() -> void:
	SCREEN_SIZE = get_viewport_rect()
