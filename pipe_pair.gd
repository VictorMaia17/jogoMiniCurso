extends Node2D

@export var speed: float = 150.0

func _process(delta):
	position.x -= speed * delta

	# Remove o cano quando sair totalmente da tela
	if position.x < -300:
		queue_free()
