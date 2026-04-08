extends RichTextLabel


func _shortcut_input(event: InputEvent) -> void:
	if event.is_pressed():
		queue_free()
