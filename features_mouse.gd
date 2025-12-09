extends VBoxContainer
var clock_is_running = false
@onready var clock_button = $Clock/Button
@onready var clock = $Clock/Label
@onready var longest_clock = $LifeStats/Label2
@onready var lives_tracker = $LifeStats/Label

var clock_time : float = 0.0
var longest_clock_time : float = 0.0
var lives_lost = 0
var items_eaten = 0
var liquids_drank = 0


func _process(delta):
	if clock_is_running == false:
		return
		
	clock_time += delta
	clock.text = " Time Alive:" + float_into_clock_time(clock_time)
	
	if clock_time > longest_clock_time:
		longest_clock_time = clock_time
		longest_clock.text = " Longest Life: " + float_into_clock_time(longest_clock_time)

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

func timer_button_pressed():
	if clock_is_running:
		end_clock()
	else:
		start_clock()
		
func start_clock():
	clock_is_running = true
	clock_button.text = "Dead"
	
func end_clock():
	lives_lost += 1
	lives_tracker.text = "Lives lost: " + str(lives_lost) + " "
	clock_time = 0.0
	clock_is_running = false
	clock_button.text = "Start Clock"
	clock.text = " Time Alive: 0:00:00 "


func ate_food():
	items_eaten += 1
	get_node("Eaten/Label").text = " Items Eaten: " + str(items_eaten) + " "


func drank_liquid():
	liquids_drank += 1
	get_node("Drank/Label").text = " Liquids Drank: " + str(liquids_drank) + " "
	
func report_score():
	clock_is_running = false
	var game_total : float = ((items_eaten + liquids_drank) * 100.0) + floorf(longest_clock_time) * 10.0
	
	if lives_lost > 0:
		game_total = game_total / (lives_lost + 1)
	
	if $Finished/Button.button_pressed:
		game_total = game_total * 2
		
	if $Escaped/Button.button_pressed:
		game_total = game_total * 2
		
	return game_total
