extends Control


func _ready() -> void:
	Global.get_text_notation(Global.money)
	$ColorRect/Label.text = Global.notated_number

func update():
	Global.get_text_notation(Global.money)
	$ColorRect/Label.text = Global.notated_number
