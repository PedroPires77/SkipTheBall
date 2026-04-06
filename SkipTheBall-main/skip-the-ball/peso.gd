extends Area2D

@export var aumento_gravidade: float = 500.0
@export var duracao_peso: float = 4.0
var ativo := false

func _ready():
	visible = false
	await get_tree().create_timer(10.0).timeout
	iniciar_ciclo()

func iniciar_ciclo():
	while true:
		reposicionar()
		visible = true
		ativo = true
		await get_tree().create_timer(4.0).timeout
		visible = false
		ativo = false
		await get_tree().create_timer(6.0).timeout

func reposicionar():
	var x = randf_range(50, 750)
	var y = randf_range(130, 300)
	position = Vector2(x, y)

func _on_body_entered(body: Node2D):
	if body is CharacterBody2D and ativo:
		body.ativar_peso(aumento_gravidade, duracao_peso)
