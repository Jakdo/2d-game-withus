extends Node2D

const PlayerScript = preload("res://scripts/player.gd")
const CoinScript = preload("res://scripts/coin.gd")

const WORLD_WIDTH := 1900.0
const WORLD_HEIGHT := 620.0

var player: CharacterBody2D
var score_label: Label
var coins_collected := 0
var total_coins := 0


func _ready() -> void:
	_add_background()
	_add_platform(Vector2(950, 590), Vector2(1900, 60))
	_add_platform(Vector2(180, 510), Vector2(400, 28))
	_add_platform(Vector2(480, 420), Vector2(200, 28))
	_add_platform(Vector2(750, 350), Vector2(200, 28))
	_add_platform(Vector2(1020, 420), Vector2(200, 28))
	_add_platform(Vector2(1270, 340), Vector2(200, 28))
	_add_platform(Vector2(1580, 455), Vector2(280, 28))

	player = PlayerScript.new()
	player.name = "Player"
	player.position = Vector2(80, 455)
	player.add_to_group("player")
	add_child(player)

	_add_coin(Vector2(480, 375))
	_add_coin(Vector2(750, 305))
	_add_coin(Vector2(1020, 375))
	_add_coin(Vector2(1270, 295))
	_add_coin(Vector2(1580, 410))
	total_coins = 5

	_add_hud()


func _process(_delta: float) -> void:
	if player.global_position.y > WORLD_HEIGHT + 100.0:
		get_tree().reload_current_scene()


func _add_background() -> void:
	var background := Polygon2D.new()
	background.polygon = PackedVector2Array([
		Vector2.ZERO,
		Vector2(WORLD_WIDTH, 0),
		Vector2(WORLD_WIDTH, WORLD_HEIGHT),
		Vector2(0, WORLD_HEIGHT)
	])
	background.color = Color("18243a")
	background.z_index = -10
	add_child(background)


func _add_platform(at: Vector2, size: Vector2) -> void:
	var platform := StaticBody2D.new()
	platform.position = at
	add_child(platform)

	var collider := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = size
	collider.shape = shape
	platform.add_child(collider)

	var visual := Polygon2D.new()
	visual.polygon = PackedVector2Array([
		Vector2(-size.x / 2.0, -size.y / 2.0),
		Vector2(size.x / 2.0, -size.y / 2.0),
		Vector2(size.x / 2.0, size.y / 2.0),
		Vector2(-size.x / 2.0, size.y / 2.0)
	])
	visual.color = Color("466b8a")
	platform.add_child(visual)


func _add_coin(at: Vector2) -> void:
	var coin := CoinScript.new()
	coin.position = at
	coin.collected.connect(_on_coin_collected)
	add_child(coin)


func _add_hud() -> void:
	var canvas := CanvasLayer.new()
	add_child(canvas)

	score_label = Label.new()
	score_label.position = Vector2(24, 18)
	score_label.add_theme_font_size_override("font_size", 22)
	canvas.add_child(score_label)
	_update_score()

	var instructions := Label.new()
	instructions.position = Vector2(24, 52)
	instructions.text = "Move: left / right arrows    Jump: Space or Enter    Collect every coin!"
	instructions.add_theme_font_size_override("font_size", 16)
	canvas.add_child(instructions)


func _on_coin_collected() -> void:
	coins_collected += 1
	_update_score()
	if coins_collected == total_coins:
		score_label.text += "  -  Level clear!"


func _update_score() -> void:
	score_label.text = "Coins: %d / %d" % [coins_collected, total_coins]
