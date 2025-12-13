extends VBoxContainer
var clock_is_running = false
@onready var clock_button = $Clock/Button
@onready var clock = $Clock/Label

var clock_time : float = 0.0
var airlocks = 0
var assists = 0
var attacks = 0

func _process(delta):
	if clock_is_running == false:
		return
		
	clock_time += delta
	clock.text = " Time Alive:" + float_into_clock_time(clock_time)

func float_into_clock_time(time):
	time = int(time)
	var seconds = str(time % 60)
	if len(seconds) < 2:
		seconds = "0" + seconds
	var minutes = str((time / 60) % 60)
	if len(minutes) < 2:
		minutes = "0" + minutes
	var hours = str(time / int(pow(60, 2)))
	var clock_string = " " + hours + ":" + minutes + ":" + seconds + " "
	return clock_string
	
func entered_airlock():
	airlocks += 1
	$Airlocks/Label.text = " Unique Airlocks Entered: " + str(airlocks) + " "

func timer_button_pressed():
	if clock_is_running:
		end_clock()
	else:
		start_clock()
		
func start_clock():
	clock_is_running = true
	clock_button.text = "Dead"
	
func end_clock():
	clock_time = 0.0
	clock_is_running = false
	clock_button.text = "Start Clock"
	clock.text = " Time Alive: 0:00:00 "

func report_score():
	clock_is_running = false
	var game_total : float = floorf(clock_time) * 10.0 + (airlocks * 5.0) + (attacks * 200.0) + (assists * 200.0)
	
	if $HBoxContainer6/Button.button_pressed:
		game_total = game_total * 2
		
	if $HBoxContainer7/Button.button_pressed:
		game_total = game_total * 2
		
	return game_total

func assisted_crew():
	assists += 1
	$Assists/Label.text = " Crew Assisted: " + str(assists) + " "

func attacked_antag():
	attacks += 1
	$Attacks/Label.text = " Blows landed on Antags: " + str(attacks) + " "
