extends Node2D
@onready var score_label = $Score
@onready var canvas = $GameOverUI
@onready var ScoreFinal = $GameOverUI/Control/CenterContainer/TextureRect/VBoxContainer/ScoreFinal
var points = 0
var multiplicador = 1

func _ready():
	pass

func game_over():
	print("Entrou na func Game Over")
	canvas.visible = true
	ScoreFinal.text = "Score: " + str(points)
	get_tree().paused = true

func add_points():
	print("Catou a estrela")
	points += multiplicador
	score_label.text = "Score:" + str(points)

func ativar_dobro():
	multiplicador = 2
	await get_tree().create_timer(10.0).timeout
	multiplicador = 1

func _on_button_pressed():
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_bomb_body_entered(_body: Node2D) -> void:
	pass

func _on_fire_body_entered(_body: Node2D) -> void:
	pass

func _on_ice_body_entered(_body: Node2D) -> void:
	pass

func _on_pena_body_entered(_body: Node2D) -> void:
	pass

func _on_peso_body_entered(_body: Node2D) -> void:
	pass

func _on_power_body_entered(_body: Node2D) -> void:
	pass
