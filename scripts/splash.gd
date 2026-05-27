extends Control

# Tela inicial. Existe para destravar o áudio em navegadores
# (Safari/Chrome só permitem áudio depois de um primeiro toque).

func _ready() -> void:
	# A fonte padrão do Godot não tem emojis. Aplica a fonte de emoji colorida
	# só no Label do 🐾 — o título "Toque para começar" fica com a fonte normal.
	var fonte_emoji = load("res://assets/fonts/NotoColorEmoji.ttf")
	if fonte_emoji != null:
		$Centro/EmojiGrande.add_theme_font_override("font", fonte_emoji)


func _on_botao_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Zoologico.tscn")
