extends AnimationPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Globals.fuck_tits:
		play("jiggle_physics_bigger_tits")
	else:
		if Globals.fuck:
			play("jiggle_physics")
	


func _on_animation_finished(anim_name: StringName) -> void:
	Globals.fuck = false #SP here, no more fucking for you my friend 
	Globals.fuck_tits = false #no more fucking tits, and i loved those mountains, dearly and friendly and shitlly and sillyly SP
#BTW I MANAGED TO BREAK EVERTHING WHILE MERGING BRANCHES TRYING TO GET THIS INTO MY BRANCH, FUCK ME, DEARKY FRIENDLY AND FUCKLY SP
