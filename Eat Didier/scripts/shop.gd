extends Control

func _ready() -> void:
	UiMusic.play_music_level()
	
	change_on_ready($HBoxContainer/VBoxContainer/ClassicRoot, Global.ClassicRootKills)
	if Global.goldenRoot: change_on_ready($HBoxContainer/VBoxContainer/GoldenRoot, Global.GoldenRootKills)
	if Global.diamondRoot: change_on_ready($HBoxContainer/VBoxContainer/DiamondRoot, Global.DiamondRootKills)
	if Global.spaceRoot: change_on_ready($HBoxContainer/VBoxContainer/SpaceRoot, Global.SpaceRootKills)
	if Global.pixelRoot: change_on_ready($HBoxContainer/VBoxContainer2/PixelRoot, Global.PixelRootKills)
	if Global.fireRoot: change_on_ready($HBoxContainer/VBoxContainer2/FireRoot, Global.FireRootKills)
	if Global.appleRoot: change_on_ready($HBoxContainer/VBoxContainer2/AppleRoot, Global.AppleRootKills)
	if Global.fourdRoot: change_on_ready($"HBoxContainer/VBoxContainer2/4DRoot", Global.FourDRootKills)

func _on_classic_root_button_pressed() -> void:
	button_pressed($HBoxContainer/VBoxContainer/ClassicRoot/Button, 0, load("res://Player Skins/ClassicRoot.png"))


func _on_golden_root_button_pressed() -> void:
	button_pressed($HBoxContainer/VBoxContainer/GoldenRoot/Button, 200, load("res://Player Skins/GoldenRoot.png"))
	Global.goldenRoot = true

func _on_diamond_root_button_pressed() -> void:
	button_pressed($HBoxContainer/VBoxContainer/DiamondRoot/Button, 1000, load("res://Player Skins/DiamondRoot.png"))
	Global.diamondRoot = true


func _on_space_root_button_pressed() -> void:
	button_pressed($HBoxContainer/VBoxContainer/SpaceRoot/Button, 6000, load("res://Player Skins/SpaceRoot.png"))
	Global.spaceRoot = true


func _on_pixel_root_button_pressed() -> void:
	button_pressed($HBoxContainer/VBoxContainer2/PixelRoot/Button, 42_000, load("res://Player Skins/PixelRoot.png"))
	Global.pixelRoot = true


func _on_fire_root_button_pressed() -> void:
	button_pressed($HBoxContainer/VBoxContainer2/FireRoot/Button, 336_000, load("res://Player Skins/FireRoot.png"))
	Global.fireRoot = true


func _on_apple_root_button_pressed() -> void:
	button_pressed($HBoxContainer/VBoxContainer2/AppleRoot/Button, 3_000_000, load("res://Player Skins/AppleRoot.png"))
	Global.appleRoot = true


func _on_fourd_root_button_pressed() -> void:
	button_pressed($"HBoxContainer/VBoxContainer2/4DRoot/Button", 30_000_000, load("res://Player Skins/4DRoot.png"))
	Global.fourdRoot = true


func button_pressed(button, price, loaded_image):
	if button.text == " équiper ":
		Global.skin = loaded_image
		get_tree().change_scene_to_file("res://scenes/menu.tscn")
	else:
		if Global.money >= price:
			button.text = " équiper "
			button.get_child(0).queue_free()
			Global.money -= price
			$MoneyDisplay.update()

func change_on_ready(node_path, kills):
	node_path.get_child(0).text = " équiper "
	
	if len(node_path.get_child(0).get_children()) > 0:
		node_path.get_child(0).get_child(0).queue_free()
		
	node_path.get_child(2).text += " | " + str(kills) + "💀"
