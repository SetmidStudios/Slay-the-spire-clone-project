extends Node2D

@export var card_scene: PackedScene
@export var deck: Array[card_data] = []

@onready var hand = $HBoxContainer

var draw_pile: Array[card_data] = []

func _ready():
	print(deck)
	draw_start_hand()
	deck = draw_pile

func draw_start_hand():
	for i in range(5):
		draw_random_card()

func draw_random_card():
	if deck.is_empty():
		return

	var random_index = randi() % deck.size()
	var card_datas = deck[random_index]
	var card_ui = card_scene.instantiate()
	print("done")
	card_ui.set_data(card_datas)  # your custom function in CardUIhand.add_child(card_ui)
	hand.add_child(card_ui)
