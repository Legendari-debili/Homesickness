extends Node

## GLOBAL VARIABLES ##
var ep: int = 15
var pos_y: int = 0
var level_count: int = 3

# Variables which can only be resetted using full_reset #
var in_game: bool = false
var touched_end: bool = false

## Variables which why the fuck reset? dearly your lovley SP :3
var fuck:bool = false #btw don`t worry D it`s just for animations and nothing else yet, dearly your now very nice SP :3 p.s. fuck you me and everybody and everything
var fuck_tits:bool = false #still just animation D: this time for strong fuck i mean jump dearly your not very or very nice friend SP
func reset_global_variables(full_reset: bool = false) -> void:
	ep = 15
	pos_y = 0
	touched_end = false
	
	if full_reset:
		level_count = 3
		in_game = false
