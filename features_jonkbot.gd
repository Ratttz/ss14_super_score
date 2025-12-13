extends VBoxContainer
var clock_is_running = false
@onready var clock_button = $Clock/Button
@onready var clock = $Clock/Label

var clock_time : float = 0.0
var jokes_told = 0
var trips = 0
var unique_trips = 0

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
	
func told_joke():
	jokes_told += 1
	$HBoxContainer4/Label.text = " Jokes told: " + str(jokes_told) + " "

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
	var game_total : float = floorf(clock_time) * 10.0 + (jokes_told * 10.0) + (unique_trips * 200.0) + (trips * 10.0)
	
	if $HBoxContainer6/Button.button_pressed:
		game_total = game_total * 2
		
	if $HBoxContainer7/Button.button_pressed:
		game_total = game_total * 2
		
	return game_total


func tripped_someone():
	trips += 1
	$HBoxContainer5/Label.text = " Trips: " + str(trips) + " "

func new_victim():
	unique_trips += 1
	$HBoxContainer8/Label.text = " Unique Victims: " + str(unique_trips) + " "
