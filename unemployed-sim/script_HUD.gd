extends Control
@onready var energyBar:ProgressBar =$ProgressBar
@onready var energyText=$ProgressBar/txt_energy
var string_center="[center]Energy: "

@onready var text_status=$ProgressBar/txt_status
var currentAction:String="Standing around"

enum states {scroll,chill,sleep}
var currentState:states=states.chill

var currentEnergy:float=80
var timeBetweenUpdates:float=0.8
var timer:float=0
var energyLostPerSecond:float=100/40 

var scrolling:bool=false

@export var chanceOfSpawnPerTry:float=0.23
@export var timeBetweenEachTry:float=4
var timerForSearching:float=0

@onready var clock=$clock
@export var timePerMonth:float=60
var timeTimer:float=0
var monthsPassed:int=0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	UpdateEnergyBar()
	pass # Replace with function body.


func UpdateEnergyBar():
	energyBar.value=currentEnergy	

	energyText.text=string_center+str(ceil(currentEnergy))
	
	var txt:String
	match currentState:
		states.chill:
			txt="Standing around"
		states.scroll:
			txt="Scrolling LonkedOn"
		states.sleep:
			txt="Sleeping"
		
	text_status.text=txt
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("toggle"):
		scrolling=!scrolling
		if scrolling:
			currentAction="Scrolling LonkedOn"
		else:
			currentAction="Standing around"
		UpdateEnergyBar()
	
	match currentState:
		states.chill:
			pass
		states.scroll:
			UpdateLonkedOn(delta)
		states.sleep:
			UpdateSleep(delta)
	
	UpdateClock(delta)

func UpdateSleep(delta:float):
	timer+=delta
	if timer>timeBetweenUpdates:
		timer=0
		currentEnergy+=randf_range(-1,6)
		if currentEnergy>100:
			currentEnergy=100
		UpdateEnergyBar()
	pass
	
func UpdateLonkedOn(delta:float):
	#RemoveEnergy
	timer+=delta
	if timer > timeBetweenUpdates:
		timer=0
		currentEnergy-=energyLostPerSecond*timeBetweenUpdates
		energyBar.value=currentEnergy
		UpdateEnergyBar()
		
	timerForSearching+=delta
	if timerForSearching>timeBetweenEachTry:
		print_debug(str(timerForSearching))
		timerForSearching=0
		var random=randf()
		if random <= chanceOfSpawnPerTry:
			SpawnJob()

func SpawnJob():
	$lead_wahoo.show()
	await get_tree().create_timer(2).timeout
	$lead_wahoo.hide()
	
	pass

func _on_add_5_pressed() -> void:
	currentEnergy+=5
	if currentEnergy>100:
		currentEnergy=100
	
	UpdateEnergyBar()
	pass # Replace with function body.


func _on_remove_5_pressed() -> void:
	currentEnergy-=5
	if currentEnergy<0:
		currentEnergy=0
	
	UpdateEnergyBar()
	pass # Replace with function body.

func UpdateClock(delta:float):
	timeTimer+=delta
	if timeTimer>timePerMonth:
		timeTimer=0
		monthsPassed+=1
	clock.text="Month: "+str(monthsPassed)
	
	
func StateButtonPressed(btn:states):
	if btn==currentState:
		return
	
	currentState=btn
	UpdateEnergyBar()
	
	pass

func _on_btn_scroll_pressed() -> void:
	StateButtonPressed(states.scroll)
	pass # Replace with function body.


func _on_btn_chill_pressed() -> void:
	StateButtonPressed(states.chill)
	pass # Replace with function body.


func _on_btn_sleep_pressed() -> void:
	StateButtonPressed(states.sleep)
	pass # Replace with function body.
