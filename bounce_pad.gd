extends Area2D

@export var base_force: float = 800.0
@export var momentum_bonus: float = 150.0
@export var max_force: float = 1400.0

var bounce_sound = AudioStreamPlayer.new()

func _ready():
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
	
	add_child(bounce_sound)
	bounce_sound.stream = preload("res://Audio/drop_004.ogg")
	bounce_sound.volume_db = -8

func _on_body_entered(body: Node2D):
	if body is CharacterBody2D:
		var chain = int(body.get_meta("bounce_chain", 0))
		var last_pad = body.get_meta("last_pad", -1)

		if last_pad != get_instance_id():
			chain += 1

		var force = minf(
			base_force + (chain - 1) * momentum_bonus,
			max_force
		)

		body.velocity.y = -force * body.gravity_direction
		body.rebound_available = true
		bounce_sound.play()

		body.set_meta("bounce_chain", chain)
		body.set_meta("last_pad", get_instance_id())

		print("Bounce chain: ", chain)
