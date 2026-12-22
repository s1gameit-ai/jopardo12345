extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed(node) -> void: #otvetit
	$Panel2.visible = false
	if node.text == voprosi.voprosiki[voprosi.current]["correct"]:
		voprosi.score += voprosi.voprosiki[voprosi.current]["score"]
	else:
		voprosi.score -= voprosi.voprosiki[voprosi.current]["score"]
	$Panel/Label.text = "побед:" + str(voprosi.score)

func _on_button_pressed_vopros(node) -> void:
	
	$Panel2.visible = true
	voprosi.current = node.get_meta("number", 0)
	$Panel2/Label.text = voprosi.voprosiki[voprosi.current]["question"]
	$Panel2/VBoxContainer/HBoxContainer/VBoxContainer/Button.text = voprosi.voprosiki[voprosi.current]["correct"]
	$Panel2/VBoxContainer/HBoxContainer/VBoxContainer/Button2.text = voprosi.voprosiki[voprosi.current]["incorrect1"]
	$Panel2/VBoxContainer/HBoxContainer/VBoxContainer2/Button.text = voprosi.voprosiki[voprosi.current]["incorrect2"]
	$Panel2/VBoxContainer/HBoxContainer/VBoxContainer2/Button2.text = voprosi.voprosiki[voprosi.current]["incorrect3"]
