extends Control

func _ready() -> void:
	UiMusic.play_music_level()
	$BestScore.text = "Best Score : " + str(Global.best_score)
	
	$Label.text = "multiplicateur de kills : " + str(Global.kill_multiplicator)
	Global.get_text_notation(Global.kill_multiplicator_price)
	$Label/Price.text = Global.notated_number
	

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level.tscn")


func _on_shop_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/shop.tscn")

func _process(_delta: float) -> void:
	$SkinImage.texture = Global.skin


func _on_multiplicator_button_pressed() -> void:
	if Global.money >= Global.kill_multiplicator_price:
		Global.money -= int(Global.kill_multiplicator_price)
		$MoneyDisplay.update()
		Global.kill_multiplicator_price = exp(Global.kill_multiplicator)
		Global.get_text_notation(Global.kill_multiplicator_price)
		$Label/Price.text = Global.notated_number
		Global.kill_multiplicator += 1
		$Label.text = "multiplicateur de kills : " + str(Global.kill_multiplicator)
