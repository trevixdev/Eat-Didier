extends Control


func _ready() -> void:
	Global.get_text_notation(Global.money - Global.money_before_game)
	$Coins.text = "+" + str(Global.notated_number) + "\n" + "+" + str(Global.kills_on_game) + "💀"


func _on_restart_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")


func _on_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu.tscn")
