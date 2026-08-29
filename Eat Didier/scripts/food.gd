extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.scale_index += 1
		body.scale = Vector2(log(body.scale_index), log(body.scale_index)) * 2
		queue_free()
		UiMusic.play_FX(load("res://eat_fx.mp3"), 2.0)
		Global.score += 1
	

func _on_area_entered(area: Node2D) -> void:
	if area is Ennemy:
		area.scale += Vector2(0.2, 0.2)
		queue_free()
