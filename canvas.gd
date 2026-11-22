extends CanvasLayer
class_name Canvas

var can_view_operation_screen = true
var operation_toggled = false

var icon_holder: HBoxContainer:
	get: return get_node_or_null("GUI/IconHolder") 
	
var played = false
@onready var start_lightning: ColorRect = $MainMenu/StartLightning
@onready var time_label: Label = $TimeLabel
@onready var play: TextureButton = $MainMenu/Play

func _ready():
	# pause
	get_tree().paused = true
	
	if Game.instance.won:
		# visibilize
		time_label.visible = true
		time_label.text = "Time: " +  Game.instance.win_time
	else:
		time_label.visible = false
		
	
func _process(delta: float) -> void:
	if Input.is_key_pressed(KEY_ESCAPE) and can_view_operation_screen:
		if $AnimationPlayer.is_playing():
			return
		if !operation_toggled:
			$AnimationPlayer.play("slide_down2")
			operation_toggled = true
		else:
			$AnimationPlayer.play_backwards("slide_down2")
			operation_toggled = false

func _on_play_button_pressed() -> void:
	play.disabled = true
	play.self_modulate = Color(0.589, 0.589, 0.589, 1.0)
	Game.instance.is_speedrunning = true
	Game.instance.play_time = 0
	start_lightning.visible = true
	$Timer.start(0.25)
	await $Timer.timeout
	$FadeAnimator.play("fade")
	await $FadeAnimator.animation_finished
	get_tree().paused = false
	$MainMenu.visible = false
	start_lightning.visible = false
	$FadeAnimator.play_backwards("fade")
	played = true
	play.disabled = false
	Game.instance.enter_level(0)

#func _on_timer_timeout() -> void:
	#$FadeAnimator.play("fade")
#
#
#func _on_fade_animator_animation_finished(anim_name: StringName) -> void:
	#if (anim_name == "fade" and not played):
		#get_tree().paused = false
		#$MainMenu.visible = false
		#start_lightning.visible = false
		#$FadeAnimator.play_backwards("fade")
		#played = true
		#Game.instance.enter_level(0)
