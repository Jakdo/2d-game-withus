extends CharacterBody2D

@export var speed := 280.0
@export var jump_velocity := -560.0

var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")


func _ready() -> void:
	var collider := CollisionShape2D.new()
	var shape := CapsuleShape2D.new()
	shape.radius = 13.0
	shape.height = 40.0
	collider.shape = shape
	add_child(collider)

	var visual := Polygon2D.new()
	visual.name = "Visual"
	visual.polygon = PackedVector2Array([
		Vector2(-12, -18), Vector2(12, -18), Vector2(12, 18), Vector2(-12, 18)
	])
	visual.color = Color("55d6be")
	add_child(visual)

	var camera := Camera2D.new()
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 5.0
	camera.limit_left = 0
	camera.limit_right = 1900
	camera.limit_top = 0
	camera.limit_bottom = 620
	add_child(camera)


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta

	var direction := Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * speed

	if direction != 0.0:
		$Visual.scale.x = sign(direction)

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity

	move_and_slide()
