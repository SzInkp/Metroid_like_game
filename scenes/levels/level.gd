extends Node2D

var bullet_scene = preload("res://scenes/bullets/bullet.tscn")

# Called when the node enters the scene tree for the first time.
func _ready():
	var light_tween = create_tween()
	light_tween.set_loops()
	light_tween.tween_property($PointLight2D3,"energy", 1.5, 2)
	light_tween.tween_property($PointLight2D3,"energy", 0.5, 2)

func _on_player_shoot(pos: Vector2, dir: Vector2) -> void:
	var bullet = bullet_scene.instantiate() as Area2D
	$Bullets.add_child(bullet)
	bullet.setup(pos, dir)
