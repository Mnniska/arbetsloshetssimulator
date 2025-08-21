extends Node
class_name game_state
@export var stateName:game_manager.states
@export var buttons:Array[Button]
@export var exit_state:game_manager.states


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.

func _process(delta: float) -> void:
	
	pass

func EnterState():
	
	for button in buttons:
		button.show()
	
	pass


func ExitState():
	
	for button in buttons:
		button.hide()
	
	pass
