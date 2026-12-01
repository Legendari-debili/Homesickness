extends AnimationPlayer
#fuck animation, as johnny silver dick said:"He's fucked in the head, 
#the world's fucked in the head,
# and YOU'RE fucked in the head because MY fucked up head is inside it"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Globals.play_animation2: 
		play("bounce_physics_2")
	else:
		if Globals.play_animation: 
			play("bounce_physics")
		
		


	
