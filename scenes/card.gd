extends Control
var data: Resource

func set_data(card_data):
	data = card_data
	$NameLabel.text = data.name
	$DescriptionLabel.text = data.description
	print("ya")
