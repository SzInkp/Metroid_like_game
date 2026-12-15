extends Area2D

var direction: Vector2 
var speed := 200
	
func _ready():
	var tween = get_tree().create_tween()
	tween.tween_property($Sprite2D,"scale",Vector2.ONE,0.1).from(Vector2.ZERO)
	$AudioStreamPlayer2D.play()
	
	
func setup(pos: Vector2 , dir: Vector2):
	position = pos + dir * 16
	direction = dir
	
func _physics_process(delta: float) -> void:
	position += direction * speed * delta
	rotation = direction.angle()


func _on_body_entered(body: Node2D) -> void:
	if("hit" in body):body.hit()
	queue_free()
