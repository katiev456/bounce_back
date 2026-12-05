extends Area2D

@export var rise_speed: float = 25.0
@export var vertical_speed: float = 65.0
@export var chase_direction: Vector2 = Vector2.RIGHT

var starting_position: Vector2
var section_spawn: Vector2 = Vector2(200, 300)
var vertical_section: bool = false

func _ready():
	starting_position = global_position

	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)


func _physics_process(delta):
	position += chase_direction.normalized() * rise_speed * delta


func start_vertical(spawn_position: Vector2):
	if vertical_section:
		return

	vertical_section = true
	section_spawn = spawn_position

	chase_direction = Vector2.UP
	rise_speed = vertical_speed

	rotation_degrees = -90

	global_position = spawn_position + Vector2(0, 500 * absf(scale.x) + 250)
	starting_position = global_position


func _on_body_entered(body: Node2D):
	if body is CharacterBody2D:
		body.register_death()

		var checkpoint: Vector2 = body.get_meta("checkpoint", section_spawn)

		body.global_position = checkpoint
		body.reset_abilities()

		if vertical_section:
			rise_speed = vertical_speed
			global_position = checkpoint + Vector2(0, 500 * absf(scale.x) + 250)
		else:
			global_position = starting_position
