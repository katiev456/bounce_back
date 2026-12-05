extends AudioStreamPlayer

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	stream = preload("res://game_music.wav")
	volume_db = -15
	bus = "Master"
	finished.connect(restart_music)
	play()

func restart_music():
	play()
