extends Node

const liquid_ingredients = ["wine","blue curacao","grenadine","vodka","rum",
	"whiskey","lemon juice","cream","cognac","coffee liqueur","tequila",
	"redbool","pineapple juice","cream","vermouth","berry juice","banana juice",
	"tomato juice","watermelon juice","gin","orange juice","milk","cola",
	"sol dry","blood","dr. gibb","space mountain wind","ale","ethanol",
	"fourteen loko","soda water","apple juice","absinthe","vinegar","water",
	"capsaicin oil","nothing","soy milk","spaceup","melonliquor","tea",
	"hot sauce","milk","champagne","mayo","bbq sauce","ketchup","oil",
	"soy sauce","vinaigrette","universal enzyme","slime","coffee"
	]
	
const mixed_drinks = ["acid spit", "alien brain hemorrhage", "irish cream","allies cocktail",
	"martini","amasec","andalusia","antifreeze","iced tea","arnold palmer","lemonade","atomic bomb",
	"b52","irish slammer","vodka redbool","blue hawaiian","coconut rum","cog champ","screwdriver",
	"bahama mama","barefoot","banana honk","beepsky smash","black russian","bloody mary","booger",
	"bravebull","bronx","cosmopolitan","cream of coconut","crush depth","rootbeer float","ice cream",
	"cuba libre","dark and stormy","demon's blood","devil's kiss","doctor's delight","driest martini",
	"eggnog","electric shark","erika surprise","ethanol breakdown","gargle blaster","gin fizz",
	"gildlager","grog","hippiesdelight","hooch","hot cocoa","iced beer","iced coffee","iced green tea",
	"irish bool","irish coffee","jack rose","jungle bird","kalimotxo","orange lime soda","lemon lime",
	"long island iced tea","manhattan","manhattan project","manly dorf","margarita","martini",
	"mead","mojito","monkey business","moonshine","nuclear cola","patron","painkiller","pina colada",
	"posca","radler","red mead","rewriter","roy rogers","rubberneck","sbiten","shirley temple",
	"silencer","snow white","soy latte","starkist","suidream","syndicate bomb","tequila sunrise",
	"three mile island","tortuga","toxin special","vampiro","vodka martini","vodka tonic",
	"whiskey cola","watermelon wakeup","white russian","whiskey soda","xeno basher","pilk",
	"the martinez","water breakdown","white gilgamesh","caipirinha","daiquiri",
	"death in the afternooon","empress 75","espresso martini","mayojito","mimeosa","mimosa",
	"moscow mule","the sun also rises","whiskey sour", "vodka red bool"
	]
	
const technically_edible = ["paper", "animal heart","liver","kidneys","eyeballs","appendix",
	"dead mouse","brain",
	
	
	
	
	]

const food_ingredients = [ "bun", "stick of cannabis butter", "anomalous meat mass", "taco shell",
	"stick of butter", "cake batter", "cheese wheel", "chèvre disk", "chèvre log", "dough",
	"cornmeal dough", "cotton dough", "pie dough", "tortilla dough", "raw meat", "meatball",
	"table salt", "bottom bun", "top bun", "cotton bread slice", "bread slice", "butter slice",
	"cheese wedge", "cotton bottom bun", "cotton top bun", "raw croissant", "raw cotton croissant",
	"flat cotton dough", "cotton dough rope", "cotton dough slice", "flat dough", "dough rope",
	"dough slice", "flattened tortilla dough", "tortilla dough slice", "raw bear cutlet",
	"raw chicken cutlet", "raw dragon cutlet", "raw duck cutlet", "raw cutlet", "raw lizard cutlet",
	"meat patty", "raw penguin cutlet", "raw spider cutlet", "raw xeno cutlet", "red onion slice",
	"onion slice", "pineapple slice", "tofu slice", "aloe", "ambrosia vulgaris", "apple","banana",
	"berries", "cabbage", "cannabis leaves", "carrot", "chanterelle cluster", "cherry", "chili pepper",
	"cloth", "dragon flesh", "ear of corn", "eggplant", "fly amanita", "garlic", "grapes", "lemon",
	"lime","mimana","orange","potato","pumpkin","raw bacon","raw bear meat","raw carp fillet",
	"raw chicken meat","raw crab meat","raw duck meat","raw human meat","raw lizard meat",
	"raw penguin meat","raw rat meat","raw spider meat","raw xeno meat","red onion","soybeans",
	"black pepper","cornmeal","cream","fiber","flour","raw egg","rice","sugar","uncooked animal proteins",
	]
	
const simple_recipes = ["bagel","cotton bagel","grilled cheese sandwich",
	"cotton grilled cheese sandwich","pancake","bread","baguette","cotton baguette","cornbread",
	"cotton bread","burger (any)","sausage bread","cake","birthday cake","cotton cake","cotton bun",
	"boiled snail","boiled spaghetti","oatmeal","onion rings","cotton pizza","margherita pizza",
	"meat pizza","boiled rice","rice and pork","rice pudding","tomato soup","escargot","rat taco",
	"anomalous steak","bacon","steak","cutlet","chocolate bar","tofu","cotton crostini","crostini",
	"watermelon slice","4no raisins",
	]
	
const uncommon_recipes = ["cookie","oatmeal cookie","raisin cookie","sugar cookie","aloe cream",
	"cotton croissant","dumplings","muffin","waffles","soy waffles","buttered toast","meat bread",
	"two slice","mcguffin","bbq ribs","mothroach burger","rat burger","tofu burger","apple cake",
	"blueberry cake","carrot cake","cheese cake","chocolate cake","lemon cake","lime cake",
	"orange cake","pumpkin-spice cake","warm berry-pocket","warm carp-pocket","warm dank-pocket",
	"warm honk-pocket","warm moth-pocket","warm pizza-pocket","warm spicy-pocket","warm stonk-pocket",
	"warm teriyaki-pocket","warm donk-pocket","enchiladas","corn in butter","space fries",
	"carrot fries","nachos","loaded baked potato","queso","sashimi","anomalous steak","spaghetti",
	"butter noodles","spaghetti and meatballs","apple pie","banana cream pie","cherry pie",
	"berry clafoutis","meat pie","pumpkin pie","mushroom pizza","hawaiian pizza","egg-fried rice",
	"black-eyed gumbo","citrus salad","popcorn","bowl of hot chili","baked banana peel",
	"mushroom soup","pea soup","beef taco","meatball","cooked meat patty","spider cutlet",
	"xeno cutlet","cooked spaceshroom",
	]

const advanced_recipes = ["poppy seed bagel","brownies","chèvre chaud","cotton chèvre chaud",
	"banana muffin","berry muffin","cherry muffin","chocolate muffin","blueberry pancake",
	"chocolate chip pancake","banana bread","cream cheese bread","french toast","garlic bread",
	"spider meat bread","tofu bread","appendix burger","bacon burger","baseball burger",
	"cheese burger","duck sandwich","five alarm burger","human burger","bbq rib sandwich",
	"soylent burger","xenoburger","xeno meat bread","berry delight","brain cake","clown cake",
	"lemoon cake","slime cake","amanita jelly","cuban carp","cheesy fries","cheesy nachos",
	"cuban nachos","copypasta","amanita pie","baklava","frosty pie","xeno pie",'dank pizza',
	"donk-pocket pizza","world peazza","coleslaw",'fruit salad',"herb salad",'jungle salad',
	'kimchi salad','valid salad','bungo curry','eyeball soup','meatball soup','nettle soup',
	'french onion soup','wing fang chu','chicken taco','chocolate lava tart','grape tart',
	'dried rainbow cannabis leaves','dried tea leaves','dried tobacco leaves','bear cutlet',
	'cooked bear','cooked chicken','chicken cutlet','cooked crab','cooked duck','duck cutlet',
	]
	
const lavish_recipes = ["special brownies","jelly toast","mimana bread","moldy bread slice",
	"full american breakfast","full english breakfast","bearger","big bite burger","brain burger",
	"fillet-o-carp burger","cat burger","chicken sandwich","clown burger","corger","crab burger",
	"crazy hamburger","empowered burger","ghost burger","jelly burger","mime burger","roburger",
	"spellburger","super bite burger","suppermatter","chow mein","spicy rock pizza",
	"vegetable pizza","caesar salad","melon fruit bowl","bisque","cold chili","chili con carnival",
	"clown's tears","salty sweet miso cola soup","monkey's delight","stew","vegetable soup",
	"beef taco supreme","chicken taco supreme","draco","fish taco","golden apple streusel tart",
	"mime tart","dragon steak","dragon cutlet","goliath steak","lizard steak","lizard cutlet",
	"penguin filet","penguin cutlet","rouney steak",
	]
	
const jobs = ["the Captain", "the Head of Personnel", "the Head of Security", "the Quartermaster",
	"the Research Director", "the Chief Engineer", "the Chief Medical Officer", "the Warden", 
	"the Detective", "a security officer", "a security cadet", "a salvage specialist", 
	"a cargo technician", "an atmospheric technician", "a station engineer", "a technical assistant",
	"a paramedic", "a chemist", "a medical doctor", "a medical intern", "a scientist", "a research assistant",
	"a lawyer", "a bartender", "a cook", "a clown", "a mime", "a passenger", "a chaplain", "a botanist",
	"a janitor", "a librarian", "a musician", "a service-worker",
]

const department_heads = ["the Captain", "the Head of Personnel", "the Head of Security", "the Quartermaster",
	"the Research Director", "the Chief Engineer", "the Chief Medical Officer"]

const locations = ["the cargo bay", "the bridge", "the bar", "the botany lab", "the science lab", 
	"the engineering lab", "the security office", "the cargo bay shuttle", "the evac shuttle",
	"the disposal", "the library", "the courtroom", "the reporter's office", "the lawyer's office",
	"the medbay", "the maintenance ducts", "the dormitories", "the HOP office",
	]
	
const reptilian_edible = ["raisin cookie", "dumplings", "banana muffin", "berry muffin", "cherry muffin",
	"blueberry pancake", "banana bread", "meat bread", "spider meat bread", "xeno meat bread",
	"sausage bread", "plain burger", "appendix burger", "bacon burger", "baseball burger",
	"bearger", "big bite burger", "brain burger", "fillet-o-carp burger", "cat burger", "cheese burger",
	"chicken sandwich", "clown burger", "corger", "crab burger", "crazy hamburger", "duck sandwich",
	"five alarm burger", "ghost burger", "human burger", "mcguffin", "bbq rib sandwich", 
	"mothroach burger", "rat burger", "roburger", "super bite burger", "xenoburger", "apple cake",
	"berry delight", "blueberry cake", "brain cake", "lemon cake", "lemoon cake", "lime cake",
	"orange cake", "pumpkin-spice cake", "slime cake", "warm berry-pocket", "warm carp-pocket",
	"warm dank-pocket", "warm honk-pocket", "warm pizza-pocket", "warm spicy-pocket", 
	"warm stonk-pocket", "warm teriyaki-pocket", "warm donk-pocket", "cuban carp", "enchiladas",
	"bbq ribs", "sashimi", "anomalous meat mass", "anomalous steak", "boiled snail", "spaghetti",
	"spaghetti and meatballs", "apple pie", "banana cream pie", "cherry pie", "berry clafoutis",
	"meat pie", "xeno pie", "dank pizza", 'donk-pocket pizza', "margherita pizza", "meat pizza",
	"mushroom pizza", "hawaiian pizza", "spicy rock pizza", "vegetable pizza", "world peazza",
	"egg-fried rice","black-eyed gumbo", "rice and pork", "citrus salad", "fruit salad",
	"herb salad", "jungle salad", "valid salad", "melon fruit bowl", "bungo curry", "escargot",
	"eyeball soup", "meatball soup", "monkey's delight", "stew", "tomato soup", "beef taco",
	"beef taco supreme", "chicken taco", "chicken taco supreme", "draco", "fish taco", "rat raco",
	"golden apple streusel tart", "grape tart", "bacon", "cooked bear", "cooked chicken",
	"chicken cutlet", "steak", "cooked crab", "cutlet", "dragon steak", "dragon cutlet", "cooked duck",
	"duck cutlet", "goliath steak", "lizard steak", "lizard cutlet", "meatball", "cooked meat patty",
	"penguin filet", "penguin cutlet", "rouny steak", "spider cutlet", "xeno cutlet", "raw meat",
	"meatball", "chocolate bar", "brain burger", "cheese burger", "chicken sandwich", "crab burger",
	"raw meat", "raw bear cutlet", "bear cutlet", "raw chicken cutlet", "raw dragon cutlet",
	"raw duck cutlet", "raw lizard cutlet", "raw penguin cutlet", "raw spider cutlet", 
	"raw xeno cutlet", "pineapple slice", "watermelon slice"
	]
	
const moth_edible = ["cotton bagel", "cotton chèvre chaud", "cotton croissant",
	"cotton grilled cheese sandwich", "cotton baguette", "cotton bread", "cotton cake", "cotton bun",
	"warm moth-pocket", "cotton pizza", "cotton dough", "cotton crostini", "cotton bread slice",
	"cotton bottom bun", "cotton top bun", "cotton dough rope", "cotton dough slice"
	]
	
const theobromine_food_and_drink = ["brownies", "special brownies", "chocolate chip cookie",
	"chocolate cake", "chocolate lava tart", "chocolate bar", "arnold palmer", "coffee", 
	"energy drink", "fourteen loko", "hot cocoa", "iced tea", "irish bool", "rubberneck", "tea",
	"vodka red bool", "watermelon wakeup", "xeno basher"
	]

#in theory may return an array less than n, because of the nature of only_include_from
func get_and_format_n_goals(string, array, n, only_include_from = [], exclude_these = []):
	
	var result = []
	var dupe = array.duplicate(true)
	dupe.shuffle()
	
	while result.size() < n:
		if dupe == []:
			break
		
		if only_include_from == [] and exclude_these == []:
			result.append(string + dupe.pop_front())
			continue
			
		var candidate = dupe.pop_front()
		
		if only_include_from != [] and not candidate in only_include_from:
			continue
		
		if candidate in exclude_these:
			continue
			
		result.append(string + candidate)
			
		
	
	return result
