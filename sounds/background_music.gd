extends AudioStreamPlayer


func _ready() -> void:
	if OS.get_name() == "Web":
		AudioServer.register_stream_as_sample(stream)
		# Automatic looping doesn't work with samples
		finished.connect(func(): play())
