extends CharacterBody2D

var gravidade = 900
var pancada = -900
var movimento = 250
var planando = false
var gravidade_planar = 150
var congelado := false
var acelerado := false

func _physics_process(delta):
	velocity.y += (gravidade_planar if planando else gravidade) * delta
	velocity.x = 0.0 if congelado else -Input.get_axis("mover_direita", "mover_esquerda") * movimento
	if is_on_floor() and not planando:
		velocity.y = pancada
	move_and_slide()

func aplicar_gelo():
	congelado = true
	await get_tree().create_timer(1.0).timeout
	congelado = false
	movimento = 60
	await get_tree().create_timer(5.0).timeout
	movimento = 250

func aplicar_fogo():
	acelerado = true
	movimento = 500
	await get_tree().create_timer(3.0).timeout
	movimento = 250
	acelerado = false

func ativar_planar(duracao):
	planando = true
	velocity.y = 0
	await get_tree().create_timer(duracao).timeout
	planando = false

func ativar_peso(aumento, duracao):
	gravidade += aumento
	await get_tree().create_timer(duracao).timeout
	gravidade -= aumento
