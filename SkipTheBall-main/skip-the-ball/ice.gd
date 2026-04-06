extends Area2D

var ativo := false

func _ready():
	visible = false
	body_entered.connect(_on_body_entered)
	await get_tree().create_timer(3.0).timeout 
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

func _on_body_entered(body):
	if body.name == "player" and ativo:
		if not body.congelado:
			body.aplicar_gelo()
