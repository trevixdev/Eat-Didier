extends Area2D

class_name Ennemy

@export var speed := 400
@export var direction := Vector2.ZERO
@export var random_values := Vector2.ZERO
@export var iteration := 0

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		if scale > body.scale:
			get_tree().change_scene_to_file.call_deferred("res://scenes/restart.tscn")
			
			if Global.score > Global.best_score:
				Global.best_score = Global.score
				
			Global.score = 0
		else:
			body.send_message_food_spawn(position, scale.x, 50)
			queue_free()
			
			if Global.skin == load("res://Player Skins/ClassicRoot.png"): Global.ClassicRootKills += Global.kill_multiplicator
			if Global.skin == load("res://Player Skins/GoldenRoot.png"): Global.GoldenRootKills += Global.kill_multiplicator
			if Global.skin == load("res://Player Skins/DiamondRoot.png"): Global.DiamondRootKills += Global.kill_multiplicator
			if Global.skin == load("res://Player Skins/SpaceRoot.png"): Global.SpaceRootKills += Global.kill_multiplicator
			if Global.skin == load("res://Player Skins/PixelRoot.png"): Global.PixelRootKills += Global.kill_multiplicator
			if Global.skin == load("res://Player Skins/FireRoot.png"): Global.FireRootKills += Global.kill_multiplicator
			if Global.skin == load("res://Player Skins/AppleRoot.png"): Global.AppleRootKills += Global.kill_multiplicator
			if Global.skin == load("res://Player Skins/4DRoot.png"): Global.FourDRootKills += Global.kill_multiplicator
			
			Global.kills_on_game += Global.kill_multiplicator

func _on_area_entered(area: Area2D) -> void:
	if area is Ennemy:
		if scale > area.scale:
			scale += area.scale * 0.5
			area.queue_free()
		else:
			area.scale += scale * 0.5
			queue_free()
