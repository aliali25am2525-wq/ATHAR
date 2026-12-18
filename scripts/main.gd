extends Node

func _ready() -> void:
	var lbl := Label.new()
	lbl.text = "MAIN_GD_ACTIVE"
	lbl.position = Vector2(40, 40)
	var layer := CanvasLayer.new()
	layer.layer = 100
	layer.add_child(lbl)
	add_child(layer)
