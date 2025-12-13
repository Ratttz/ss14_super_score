extends GridContainer

var board : Array = []
var diag1 = [0, 6, 12, 18, 24]
var diag2 = [4, 8, 12, 16, 20]

var generic_objectives = [ "Visit the Bridge", "Visit Cargo Bay", "Visit the Kitchen", 
	"Visit Botany", "Visit Medical", "Visit Security", "Visit the HOP office", "Visit Engineering",
	"Visit the Science Labs", "Visit the Janitor's Closet", "Explore Maintenance",
	
]

var bingos = []

func _ready():
	for child in get_children():
		if not child is Button:
			continue
		child.pressed.connect(pressed.bind(child))
		board.append(false)

		
func pressed(button):
	var index : int = int(button.name.lstrip("Button"))
	
	if board[index]:
		board[index] = false
	else:
		board[index] = true
		
	var coords = Vector2i(index % 5, index / 5 )
	
	check_for_bingo_column(coords.x)
	check_for_bingo_row(coords.y)
	
	if index in diag1:
		check_for_bingo_diags(diag1)
	if index in diag2:
		check_for_bingo_diags(diag2)
		
	if not board[index]:
		uncolor_bingos(index)
	
		
func color_latest_bingo():
	for index in bingos[-1]:
		get_child(index).modulate = Color.GREEN
		
func uncolor_bingos(index):
	var bingos_to_erase = []
	
	for bingo in bingos:
		if index in bingo:
			bingos_to_erase.append(bingo)
			
	for bingo in bingos_to_erase:
		for i in bingo:
			get_child(i).modulate = Color.WHITE
		bingos.erase(bingo)
		
	for bingo in bingos:
		for i in bingo:
			get_child(i).modulate = Color.GREEN
	
	
func check_for_bingo_row(row):
	var indices = []
	var found_bingo = true
	for i in 5:
		var index = get_index_from_coord(Vector2i(i, row))
		indices.append(index)
		if board[index] == false:
			found_bingo = false
			
	if found_bingo:
		bingos.append(indices)
		color_latest_bingo()
		
func check_for_bingo_column(column):
	var indices = []
	var found_bingo = true
	for i in 5:
		var index = get_index_from_coord(Vector2i(column, i))
		indices.append(index)
		if board[index] == false:
			found_bingo = false
			
	if found_bingo:
		bingos.append(indices)
		color_latest_bingo()
	
	
func check_for_bingo_diags(diag_to_check):
	var diag = diag1
	var bingo_found = true
	
	if diag_to_check == diag2:
		diag = diag2
	
	for index in diag:
		if board[index] == false:
			bingo_found = false
			
	if bingo_found:
		bingos.append(diag.duplicate())
		color_latest_bingo()
			
	
func get_index_from_coord(coords):
	return coords.x + (coords.y * 5)
	
func load_buttons(button_texts : Array):
	for i in get_children().size():
		get_child(0).text = button_texts[i]
		
func setup_board_MOUSE():
	var objectives = generic_objectives.duplicate()
	var guaranteed_objectives = ["Disabled a Mouse Trap", "Someone has complained about you"]
	for job in BingoGoals.jobs:
		objectives.append("Bite " + job)
		job = job.capitalize()
		objectives.append(job + " pointed at you")
		
	objectives += BingoGoals.get_and_format_n_goals("Eat ", BingoGoals.food_ingredients, 10)
	objectives += BingoGoals.get_and_format_n_goals("Eat ", BingoGoals.simple_recipes, 5)
	objectives += BingoGoals.get_and_format_n_goals("Eat ", BingoGoals.uncommon_recipes, 5)
	objectives += BingoGoals.get_and_format_n_goals("Eat ", BingoGoals.advanced_recipes, 2)
	objectives += BingoGoals.get_and_format_n_goals("Eat ", BingoGoals.lavish_recipes, 2)
	objectives += BingoGoals.get_and_format_n_goals("Drink ", BingoGoals.mixed_drinks, 5)
	objectives += BingoGoals.get_and_format_n_goals("Drink ", BingoGoals.liquid_ingredients, 5)
		
	setup_board(guaranteed_objectives, objectives)
	
func setup_board_JONKBOT():
	var objectives = generic_objectives.duplicate()
	var guaranteed_objectives = ["Someone has attacked or chased you", "Someone has complained about you"]
	
	for job in BingoGoals.jobs:
		objectives.append("Insult " + job + " to their face")
		objectives.append("Trip " + job)
		objectives.append(job + " pointed at you")
		
	setup_board(guaranteed_objectives, objectives)
	
func setup_board(guaranteed_objectives, optional_objectives):
	optional_objectives.shuffle()
	
	var objectives_to_pull : int = 25 - guaranteed_objectives.size()
	var objectives = guaranteed_objectives + optional_objectives.slice(0, objectives_to_pull)
	assert(objectives.size() == 25, "nice job")
	
	objectives.shuffle()
	
	
	for child in get_children():
		if not child is Button:
			continue
		child.text = objectives.pop_front()
		
func setup_board_GREYTIDE(species):
	var objectives = generic_objectives.duplicate()
	var guaranteed_objectives = ["Someone has complained about you", "Get HOP to give you a job"]
	var exclusions = []
	var inclusions = []
	match species:
		"REPTILIAN":
			inclusions = BingoGoals.reptilian_edible
			exclusions = BingoGoals.theobromine_food_and_drink
		"MOTH":
			inclusions = BingoGoals.moth_edible
		"ARACHNID":
			exclusions = BingoGoals.theobromine_food_and_drink
		"VOX":
			exclusions = BingoGoals.theobromine_food_and_drink
		"VULPKANIN":
			exclusions = BingoGoals.theobromine_food_and_drink
			
	
	
	objectives += BingoGoals.get_and_format_n_goals("Have a friendly conversation with ", BingoGoals.jobs, 5)
	objectives += BingoGoals.get_and_format_n_goals("Get an autograph from ", BingoGoals.department_heads, 5)
	objectives += BingoGoals.get_and_format_n_goals("Perform Music in ", BingoGoals.locations, 5)
	
	objectives += BingoGoals.get_and_format_n_goals("Eat ", BingoGoals.simple_recipes, 4, inclusions, exclusions)
	objectives += BingoGoals.get_and_format_n_goals("Eat ", BingoGoals.uncommon_recipes, 5, inclusions, exclusions)
	objectives += BingoGoals.get_and_format_n_goals("Eat ", BingoGoals.advanced_recipes, 4, inclusions, exclusions)
	objectives += BingoGoals.get_and_format_n_goals("Eat ", BingoGoals.lavish_recipes, 3, inclusions, exclusions)
	
	if species == "MOTH":
		objectives += BingoGoals.get_and_format_n_goals("Drink ", BingoGoals.mixed_drinks, 20, [], [])
	else:
		objectives += BingoGoals.get_and_format_n_goals("Drink ", BingoGoals.mixed_drinks, 5, [], exclusions)
		
	setup_board(guaranteed_objectives, objectives)
	
		
	
	
func report_bingos():
	return bingos.size()
