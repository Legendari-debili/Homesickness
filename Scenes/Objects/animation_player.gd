extends AnimationPlayer
<<<<<<< Updated upstream
#fuck animation, as johnny silver dick said:"He's fucked in the head, 
#the world's fucked in the head,
# and YOU'RE fucked in the head because MY fucked up head is inside it"
=======

>>>>>>> Stashed changes

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
<<<<<<< Updated upstream
	if Globals.play_animation2: 
		play("bounce_physics_2")
	else:
		if Globals.play_animation: 
			play("bounce_physics")
		
		


	
=======
	if Globals.fuck:
		play("new_animation")
	else:
		if Globals.fuck_tits:
			play("new_animation_2")


func _on_animation_finished(anim_name: StringName) -> void:
	Globals.fuck = false  #no more fucking D: dearly SP 
	Globals.fuck_tits = false #no more fucking tits O: and i loved those mountains!!! dearly SP once again
>>>>>>> Stashed changes
