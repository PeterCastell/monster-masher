extends TextureButton
@onready var label: Label = $Label

var dest = 1


signal played 


func _on_pressed() -> void:
	get_tree().paused = false
	Game.instance.main_menu.visible = false
	Game.instance.enter_level(dest)
	Game.instance.time_label.visible = false
	emit_signal("played")
