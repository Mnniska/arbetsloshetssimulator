extends Control
@onready var energyBar:ProgressBar =$ProgressBar
var currentEnergy:float=80
var timeBetweenUpdates:float=0.8
var timer:float=0
var energyLostPerSecond:float=1

var scrolling:bool=true


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	energyBar.value=currentEnergy
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if scrolling:
		timer+=delta
		if timer > timeBetweenUpdates:
			timer=0
			RemoveLonkedInEnergy()
	
	pass
	
	
func RemoveLonkedInEnergy():
		#RemoveEnergy
		currentEnergy-=energyLostPerSecond*timeBetweenUpdates
		energyBar.value=currentEnergy
