extends Node
var current = 0
var score = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


var voprosiki = [{
	"question":"кто это? ну вон там вон! \nстоит гдето около того места",
	"correct":"ОБЫЧНЫЙ ПАРЕНЬ",
	"incorrect1":"ладья",
	"incorrect2":"он",
	"incorrect3":"орешек",
	"score":300,
}	,{
	"question":"может ли пешка ходить назад?",
	"correct":"парень, ты что псих?",
	"incorrect1":"да",
	"incorrect2":"нет",
	"incorrect3":"если дойдёт до конца.",
	"score":200,
}	]
