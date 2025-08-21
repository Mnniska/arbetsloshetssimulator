extends Control
class_name game_manager

enum states{bedroom, bed, computer, lonkedin, mail, apply}
var currentState:states=states.bedroom

var currentStateObject:game_state
@export var default_state:game_state

@export var stateObjects:Array[game_state]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	for n in stateObjects:
		n.ExitState()
		default_state.EnterState()
	
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("back"):
		if currentState!=states.bedroom:
			SwitchState(currentStateObject.exit_state)
	
	pass

func SwitchState(newState:states):
	if currentState==newState:
		print_debug("Tried to change to a state that's already active!")

	for n in stateObjects:
		if n.stateName==currentState:
			n.ExitState()
	
	for n in stateObjects:
		if n.stateName==newState:
			n.EnterState()
			currentStateObject = n
			
	currentState=newState
	
	#do camera shenanigans here? Transitions? Etc? lol
	
func _on_sleep_button_down() -> void:
	pass # Replace with function body.
	SwitchState(states.bed)

func _on_tech_button_down() -> void:
	pass # Replace with function body.
	SwitchState(states.computer)
