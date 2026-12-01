extends Area2D

signal collected


func _ready() -> void:
	var collider := CollisionShape2D.new()
	var shape := CircleShape2D.new()
	shape.radius = 12.0
	collider.shape = shape
	add_child(collider)

	var points := PackedVector2Array()
	for i in range(24):
		var angle := TAU * float(i) / 24.0
		points.append(Vector2(cos(angle), sin(angle)) * 12.0)

	var visual := Polygon2D.new()
	visual.polygon = points
	visual.color = Color("ffd166")
	add_child(visual)

	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		collected.emit()
		queue_free()
