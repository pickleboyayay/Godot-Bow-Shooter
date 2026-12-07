extends CharacterBody2D

@export_group("move and rot")
@export var move_speed: float = 120.0
@export var rotation_speed: float = 4.0
@export var rotate_with_left_right: bool = true

@export_group("Shooting")
@export var projectile_scene: PackedScene

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var muzzle: Marker2D = $Muzzle

func _ready():
	anim.play("idle")
	anim.animation_finished.connect(_on_animation_finished)

func _physics_process(delta: float) -> void:
	if rotate_with_left_right:
		var turn := Input.get_axis("ui_left", "ui_right")
		rotation += turn *rotation_speed * delta
		
		var thrust := Input.get_axis("ui_up", "ui_down")
		velocity = transform.x *thrust * move_speed
		move_and_slide()
		position.x = clamp(position.x, 16, 304)
		position.y = clamp(position.y, 16, 164)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		shoot()
		
func shoot():
	if anim.sprite_frames.has_animation("Shoot"):
		anim.play("Shoot")
	
	if projectile_scene:
		await get_tree().create_timer(0.5).timeout
		var bullet = projectile_scene.instantiate()
		bullet.global_position = muzzle.global_position
		bullet.global_rotation = global_rotation
		get_parent().add_child(bullet)
func _on_animation_finished():
	anim.play("idle")
