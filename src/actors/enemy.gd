extends CharacterBody2D

@onready var player := $"../Player"

@export var speed = 60
@export var enemy_health = 120

var enemy_pathfind

func _physics_process(_delta):
	var player_pos: Vector2 = player.global_position
	enemy_pathfind = Vector2(player_pos.x - global_position.x, player_pos.y - global_position.y).normalized()
	# print(enemy_pathfind)
	velocity = enemy_pathfind * speed
	move_and_slide()

func take_damage(amount: int) -> void:
	enemy_health -= amount
	print("enemy health: ", enemy_health)
