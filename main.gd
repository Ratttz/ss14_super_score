extends Node2D

@onready var job_selector = $VBoxContainer/HBoxContainer/CharacterBox/GenericCharacter/OptionButton
@onready var character_box = $VBoxContainer/HBoxContainer/CharacterBox
@onready var character_sprite = $VBoxContainer/HBoxContainer/CharacterBox/GenericCharacter/HBoxContainer/ColorRect2/Sprite2D
@onready var bingo_box = $VBoxContainer/HBoxContainer/BingoBox

const character_sprites : Array = [preload("res://art/mouse.png"), preload("res://art/jonkbot.png"), preload("res://art/greytide.png")]
enum jobs {MOUSE, JONKBOT, GREYTIDE}
enum species {HUMAN, REPTILIAN, SLIME, DIONA, DWARF, ARACHNID, MOTH, VOX, VULPKANIN}
var job
var selected_job : int

func _ready():
	for child in character_box.get_children():
		child.hide()
		
	character_box.get_child(0).show()
	
func job_selected(index):
	if index == -1:
		return
		
	for child in character_box.get_children():
		child.hide()
		
	job = jobs.keys()[index]
	
	character_box.get_child(0).show()
	character_box.get_node("Features" + job).show()
	
	character_sprite.texture = character_sprites[index]
	var sprite_size = character_sprite.texture.get_size() * character_sprite.scale.x
	
	if sprite_size.x > character_sprite.get_parent().size.x or sprite_size.y > character_sprite.get_parent().size.y :
		character_sprite.get_parent().custom_minimum_size = sprite_size
	
	#godot sucks sometimes
	await get_tree().process_frame
	character_sprite.position = character_sprite.get_parent().size / 2.0
	character_sprite.show()
	
	
	if index < 2:
		var bingo_string = "setup_board_" + job
		bingo_box.call(bingo_string)
		
	else:
		$VBoxContainer/HBoxContainer/CharacterBox/GenericCharacter/OptionButton2.show()
		selected_job = index
	
	
func reveal_score():
	var score = character_box.get_node("Features" + job).report_score()
	var multiplier = 1 + bingo_box.report_bingos()
	score = str(int(score * multiplier))
	
	var number_of_commas = score.length() / 3
	var left_pos = score.length() % 3
	
	if left_pos == 0:
		left_pos = 3
		
	for i in number_of_commas:
		score = score.insert(left_pos + (i*3) + i, ",")
		
	score = score.rstrip(",")
		
	$VBoxContainer/HBoxContainer3/Label.text = " Your Score is: " + score


func species_selected(index):
	var bingo_string = "setup_board_" + job
	bingo_box.call(bingo_string, species.keys()[index])
