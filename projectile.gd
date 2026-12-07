extends Area2D

@export var speed: float = 250.0

var is_moving: bool = true


func _process(delta: float) -> void:
	if is_moving == true:
		position += transform.x * speed * delta
	else:
		position.y += 1


func broken_arrow():
	$Sprite2D.texture = load("res://Broken Arrow-1.png.png")
	is_moving = false

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	broken_arrow()
	if position.x > 320:
		position.x -= 18
	if position.y < 0:
		position.y += 18
	if position.x < 0:
		position.x += 18
