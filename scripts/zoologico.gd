extends Control

const ANIMAL_CENA = preload("res://scenes/Animal.tscn")

# Lista dos animais. Para adicionar/remover, edite essa lista.
# Os sons disponíveis em assets/sons/ são .mp3 (cachorro, gato, vaca,
# macaco, galinha). Para acrescentar um animal, basta adicionar o som
# correspondente na pasta e uma nova entrada aqui.
const ANIMAIS = [
	{ "emoji": "🐶", "som": "res://assets/sons/cachorro.mp3", "cor": Color(1.0, 0.85, 0.6) },
	{ "emoji": "🐱", "som": "res://assets/sons/gato.mp3",     "cor": Color(1.0, 0.75, 0.85) },
	{ "emoji": "🐮", "som": "res://assets/sons/vaca.mp3",     "cor": Color(0.85, 0.95, 1.0) },
	{ "emoji": "🐵", "som": "res://assets/sons/macaco.mp3",   "cor": Color(0.95, 0.85, 0.7) },
	{ "emoji": "🐔", "som": "res://assets/sons/galinha.mp3",  "cor": Color(1.0, 0.95, 0.6) },
	{ "emoji": "🐷", "som": "res://assets/sons/porco.mp3",    "cor": Color(1.0, 0.85, 0.9) },
]


func _ready() -> void:
	var grade = $Grade

	for dados in ANIMAIS:
		var animal = ANIMAL_CENA.instantiate()
		# Configurar ANTES de add_child, para _ready() do animal já ver os valores.
		animal.emoji = dados["emoji"]
		animal.caminho_som = dados["som"]
		animal.cor_fundo = dados["cor"]
		animal.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		animal.size_flags_vertical = Control.SIZE_EXPAND_FILL
		grade.add_child(animal)
