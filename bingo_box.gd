extends GridContainer

var board : Array = []
var diag1 = [0, 6, 12, 18, 24]
var diag2 = [4, 8, 12, 16, 20]

var generic_objectives = [ "Visit the Bridge", "Visit Cargo Bay", "Visit the Kitchen", 
	"Visit Botany", "Visit Medical", "Visit Security", "Visit the HOP office", "Visit Engineering",
	"Visit the Science Labs", "Visit the Janitor's Closet", "Explore Maintenance",
	
	
]

const jobs = ["the Captain", "the Head of Personnel", "the Head of Security", "the Quartermaster",
	"the Research Director", "the Chief Engineer", "the Chief Medical Officer", "the Warden", 
	"the Detective", "a security officer", "a security cadet", "a salvage specialist", 
	"a cargo technician", "an atmospheric technician", "a station engineer", "a technical assistant",
	"a paramedic", "a chemist", "a medical doctor", "a medical intern", "a scientist", "a research assistant",
	"a lawyer", "a bartender", "a cook", "a clown", "a mime", "a passenger", "a chaplain", "a botanist",
	"a janitor", "a librarian", "a musician", "a service-worker",
]

const edible_things = ["raw meat", "raw cutlet", "raw chicken meat", "raw chicken cutlet",
	"raw bacon", "meatball (raw)", "meat patty", "raw bear meat", "raw bear cutlet", "raw penguin meat",
	"raw penguin cutlet", "raw duck meat", "raw duck cutlet", "raw spider cutlet", "raw xeno cutlet",
	"raw rouny meat", "raw goliath meat", "dragon flesh", "raw dragon cutlet", "raw lizard meat",
	"raw lizard cutlet", "raw crab meat", "anomalous meat mass", "spaceshroom",
	
	
]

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
	
func check_for_bingo_row(row):
	for i in 5:
		var coord = Vector2i(i, row)
		if board[get_index_from_coord(coord)] == false:
			get_node("Bingos").get_child(row).hide()
			return
	
	get_node("Bingos").get_child(row).show()
	
	
func check_for_bingo_column(column):
	for i in 5:
		var coord = Vector2i(column, i)
		if board[get_index_from_coord(coord)] == false:
			get_node("Bingos").get_child(column + 5).hide()
			return
	
	get_node("Bingos").get_child(column + 5).show()
	
	
func check_for_bingo_diags(diag_to_check):
	var bingo = $Bingos/bingo10
	
	if diag_to_check == diag2:
		bingo = $Bingos/bingo11
	
	for index in diag1:
		if board[index] == false:
			bingo.hide()
			break
		bingo.show()
		
	
func get_index_from_coord(coords):
	return coords.x + (coords.y * 5)
	
func load_buttons(button_texts : Array):
	for i in get_children().size():
		get_child(0).text = button_texts[i]
		
func setup_board_MOUSE():
	var objectives = generic_objectives.duplicate()
	objectives.append("Disabled a Mouse Trap")
	for job in jobs:
		objectives.append("Bite " + job)
		job = job.capitalize()
		objectives.append(job + " pointed at you")
		
		
		
	objectives.shuffle()
	for child in get_children():
		if not child is Button:
			continue
		child.text = objectives.pop_front()
	
func setup_board_JONKBOT():
	pass
	
func report_bingos():
	var bingos = 0
	for child in $Bingos.get_children():
		if child.visible:
			bingos += 1
	return bingos
