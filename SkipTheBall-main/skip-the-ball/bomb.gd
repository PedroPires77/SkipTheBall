extends Area2D

var velocidade := 150.0
var direcao := 1.0

func _ready():
	iniciar_ciclo()

func iniciar_ciclo():
	while true:
		direcao = 1.0
		await get_tree().create_timer(5.0).timeout
		direcao = -1.0
		await get_tree().create_timer(5.0).timeout

func _process(delta):
	position.x += velocidade * direcao * delta

func _on_body_entered(body: Node2D):
	if body.name == "player":
		get_parent().game_over()
