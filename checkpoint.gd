extends Area2D

var activated = false
var checkpoint_sound = AudioStreamPlayer.new()

func _ready():
	add_child(checkpoint_sound)
	checkpoint_sound.stream = preload("res://Audio/toggle_001.ogg")
	checkpoint_sound.volume_db = -10
	checkpoint_sound.bus = "Master"

	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body is CharacterBody2D:
		body.set_meta("checkpoint", global_position)

		if not activated:
			activated = true
			checkpoint_sound.play()
