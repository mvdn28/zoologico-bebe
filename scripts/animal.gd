extends Button

# Este script controla um único animal no zoológico.
# A cena Animal.tscn pode ser instanciada várias vezes — uma para cada animal.
# Cada instância recebe seu próprio emoji, som e cor de fundo.
#
# As variáveis com @export aparecem como campos editáveis no painel
# Inspector do Godot, e também podem ser setadas via código de fora.

# Emoji que será exibido. Default 🐶 é só fallback caso ninguém configure.
@export var emoji: String = "🐶"

# Caminho do arquivo de som a ser tocado quando o animal for tocado.
@export_file("*.ogg", "*.wav", "*.mp3") var caminho_som: String = ""

# Cor de fundo do botão. Cada animal tem uma cor diferente.
@export var cor_fundo: Color = Color(1, 1, 1)

# Player de áudio criado via código.
var player_audio: AudioStreamPlayer

# Flag para evitar que múltiplos toques rápidos disparem várias animações.
var animando: bool = false


# _ready() é chamado automaticamente pelo Godot quando o nó entra na cena.
func _ready() -> void:
	text = emoji

	# A fonte padrão do Godot não tem emojis — na Web/Windows eles apareceriam
	# como quadradinhos/códigos. Como o botão mostra só o emoji, dá pra usar a
	# fonte de emoji colorida direto nele.
	var fonte_emoji = load("res://assets/fonts/NotoColorEmoji.ttf")
	if fonte_emoji != null:
		add_theme_font_override("font", fonte_emoji)

	# Configura aparência do botão (cor, cantos arredondados, borda).
	var estilo = StyleBoxFlat.new()
	estilo.bg_color = cor_fundo
	estilo.corner_radius_top_left = 24
	estilo.corner_radius_top_right = 24
	estilo.corner_radius_bottom_left = 24
	estilo.corner_radius_bottom_right = 24
	estilo.border_width_left = 4
	estilo.border_width_right = 4
	estilo.border_width_top = 4
	estilo.border_width_bottom = 4
	estilo.border_color = cor_fundo.darkened(0.3)

	add_theme_stylebox_override("normal", estilo)
	add_theme_stylebox_override("hover", estilo.duplicate())
	add_theme_stylebox_override("pressed", estilo.duplicate())
	add_theme_stylebox_override("focus", estilo.duplicate())

	add_theme_color_override("font_color", Color(0.2, 0.15, 0.1))

	# Cria player de áudio como filho deste botão.
	player_audio = AudioStreamPlayer.new()
	add_child(player_audio)

	if caminho_som != "":
		var som = load(caminho_som)
		if som != null:
			player_audio.stream = som

	# Conecta o sinal "pressed" do botão à nossa função.
	pressed.connect(_quando_tocado)

	# Pivô de escala no CENTRO (para animação não ficar deslocada).
	pivot_offset = size / 2.0
	resized.connect(_atualizar_pivo)


func _atualizar_pivo() -> void:
	pivot_offset = size / 2.0


func _quando_tocado() -> void:
	if animando:
		return

	animando = true

	if player_audio.stream != null:
		player_audio.play()

	# Tween = animação por interpolação. Duas fases: cresce e volta.
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(self, "scale", Vector2(1.3, 1.3), 0.15)
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), 0.15)
	tween.finished.connect(func(): animando = false)
