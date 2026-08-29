extends Node2D

var rng: RandomNumberGenerator = RandomNumberGenerator.new()

var food_scene : PackedScene = preload("res://scenes/food.tscn")
var ennemy_scene: PackedScene = preload("res://scenes/ennemy.tscn")

var ennemy_target_position


func _ready() -> void:
	Global.money_before_game = Global.money
	Global.kills_on_game = 0


func _on_food_timer_timeout() -> void:
	var food = food_scene.instantiate()
	var food_path := "res://Food/(" + str(rng.randi_range(1, 100)) + ").png"
	food.position = Vector2(rng.randf_range($Player.position.x - 500 * $Player.scale.x, $Player.position.x + 500 * $Player.scale.x), 
	rng.randf_range($Player.position.y - 500 * $Player.scale.y, $Player.position.y + 500 * $Player.scale.y))
	
	food.get_child(0).texture = load(food_path)
	
	$FoodElements.add_child(food)


func _on_ennemy_timer_timeout() -> void:
	var ennemy_instance = ennemy_scene.instantiate()
	ennemy_instance.position = Vector2(rng.randf_range($Player.position.x - 500 * $Player.scale.x, $Player.position.x + 500 * $Player.scale.x),
	rng.randf_range($Player.position.y - 500 * $Player.scale.y, $Player.position.y + 500 * $Player.scale.y))
	
	$Ennemies.add_child(ennemy_instance)

func _physics_process(delta: float) -> void:
	if Global.skin == load("res://Player Skins/ClassicRoot.png"): $Player/Kills.text = str(Global.ClassicRootKills) + "💀"
	if Global.skin == load("res://Player Skins/GoldenRoot.png"): $Player/Kills.text = str(Global.GoldenRootKills) + "💀" 
	if Global.skin == load("res://Player Skins/DiamondRoot.png"): $Player/Kills.text = str(Global.DiamondRootKills) + "💀"
	if Global.skin == load("res://Player Skins/SpaceRoot.png"): $Player/Kills.text = str(Global.SpaceRootKills) + "💀"
	if Global.skin == load("res://Player Skins/PixelRoot.png"): $Player/Kills.text = str(Global.PixelRootKills) + "💀" 
	if Global.skin == load("res://Player Skins/FireRoot.png"): $Player/Kills.text = str(Global.FireRootKills) + "💀" 
	if Global.skin == load("res://Player Skins/AppleRoot.png"): $Player/Kills.text = str(Global.AppleRootKills) + "💀" 
	if Global.skin == load("res://Player Skins/4DRoot.png"): $Player/Kills.text = str(Global.FourDRootKills) + "💀"
	$Player/Score.text = "score : " + str(Global.score)
	
	if $Ennemies.get_child_count() > 0:
		for ennemy in $Ennemies.get_children():
			ennemy.iteration += 1
			ennemy.position += ennemy.direction * ennemy.speed * delta

			if ennemy.scale > $Player.scale:
				ennemy_target_position = ($Player.position - ennemy.position).normalized()
				
				if ennemy.position.distance_to($Player.position) > 3:
					ennemy.position += ennemy_target_position * ennemy.speed * delta
			elif ennemy.iteration % 50 == 0:
				ennemy.random_values = Vector2(rng.randf_range(-1, 1), rng.randf_range(-1, 1))
				ennemy.direction = ennemy.random_values.normalized()


func _on_player_food_spawn_message(ennemy_position, ennemy_scale, space_food_factor) -> void:
	for i in range(ennemy_scale * 10):
		var food = food_scene.instantiate()
		var food_path := "res://Food/(" + str(rng.randi_range(1, 100)) + ").png"
		food.position = Vector2(rng.randf_range(ennemy_position.x - 100 - ennemy_scale * space_food_factor, ennemy_position.x + 100 + ennemy_scale * space_food_factor), 
		rng.randf_range(ennemy_position.y - 100 - ennemy_scale * space_food_factor, ennemy_position.y + ennemy_scale * space_food_factor))
		
		food.get_child(0).texture = load(food_path)
		
		$FoodElements.call_deferred("add_child", food)


func _on_increment_money_timer_timeout() -> void:
	if Global.skin == load("res://Player Skins/ClassicRoot.png"): Global.money += 1
	if Global.skin == load("res://Player Skins/GoldenRoot.png"): Global.money += 5
	if Global.skin == load("res://Player Skins/DiamondRoot.png"): Global.money += 25
	if Global.skin == load("res://Player Skins/SpaceRoot.png"): Global.money += 125
	if Global.skin == load("res://Player Skins/PixelRoot.png"): Global.money += 625
	if Global.skin == load("res://Player Skins/FireRoot.png"): Global.money += 3125
	if Global.skin == load("res://Player Skins/AppleRoot.png"): Global.money += 15625
	if Global.skin == load("res://Player Skins/4DRoot.png"): Global.money += 78125
