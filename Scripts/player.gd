extends CharacterBody2D

# Constants #
const JUMP_VELOCITY: int = 30
const SPEED: int = 50
const LOST_EP_PER_BOUNCE: int = 1
const LAUNCH_LOSS_COEFFICIENT: int = 2
const LOST_EP_PER_LAUNCH: int = LOST_EP_PER_BOUNCE * LAUNCH_LOSS_COEFFICIENT

# Buttons #
@onready var menu_button_paused = $GUI/MenuButtonPaused
@onready var menu_button_lost = $GUI/MenuButtonLost
@onready var resume_button = $GUI/ResumeButton
@onready var try_again_button = $GUI/TryAgainButton

# Labels #
@onready var stats_label = $GUI/StatsLabel
@onready var pause_label = $GUI/PauseLabel
@onready var lose_label = $GUI/Lose

# Audio #
@onready var bounce_audio = $BounceAudio
@onready var launch_audio = $LaunchAudio
@onready var lose_audio = $LoseAudio
@onready var song1 = $Song1
@onready var song2 = $Song2

var rng = RandomNumberGenerator.new()

func _ready() -> void:
	while true:
		var playing_song: AudioStreamPlayer2D
		if rng.randi_range(0, 1):
			playing_song = song1
		else:
			playing_song = song2
		
		playing_song.play()
		await playing_song.finished

# Behaviour #
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if is_on_floor():
		if Input.is_action_pressed("launch"):
			velocity.y = -(Globals.ep * JUMP_VELOCITY * LAUNCH_LOSS_COEFFICIENT)
			Globals.ep = clamp(Globals.ep - LOST_EP_PER_LAUNCH, 0, INF)
			launch_audio.play()
			Globals.fuck_tits = true
		else:
			velocity.y = -(Globals.ep * JUMP_VELOCITY)
			Globals.ep = clamp(Globals.ep - LOST_EP_PER_BOUNCE, 0, INF)
			bounce_audio.play()
			Globals.fuck = true

	var direction: float = Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * Globals.ep * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, Globals.ep * SPEED)
	
	move_and_slide()

func _process(_delta: float) -> void:
	if position.y >= 100 or Globals.ep == 0:
		lose_label.visible = true
		lose_audio.play()
		if Globals.ep == 0: stats_label.text = "EP: 0\nLevels: " + str(Globals.level_count)
		get_tree().paused = true
	
		await get_tree().create_timer(5).timeout
		
		menu_button_lost.visible = true
		try_again_button.visible = true
	
	stats_label.text = "EP: " + str(Globals.ep) + "\nLevels: " + str(Globals.level_count)
	
	if Input.is_action_pressed("pause"):
		get_tree().paused = true
		menu_button_paused.visible = true
		resume_button.visible = true
		pause_label.visible = true

# Signals #
func _on_menu_pressed() -> void:
	Globals.reset_global_variables(true)
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/MainMenu/gui.tscn")

func _on_resume_pressed() -> void:
	get_tree().paused = false
	menu_button_paused.visible = false
	resume_button.visible = false
	pause_label.visible = false

func _on_try_again_pressed() -> void:
	Globals.reset_global_variables(true)
	Globals.in_game = true
	lose_label.visible = false
	get_tree().paused = false
	get_tree().call_deferred("reload_current_scene")
