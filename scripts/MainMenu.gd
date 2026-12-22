extends Control
## Главное меню игры.
## Кнопки: Начать игру, Продолжить игру, Настройки, Выход.
## Название и кнопки центрируются CenterContainer с якорями full rect.

const SAVE_PATH := "user://savegame.dat"
const LEVEL_SCENE := "res://scenes/Level.tscn"
const SETTINGS_SCENE := "res://scenes/Settings.tscn"

@onready var btn_new_game: Button = $CenterContainer/VBoxContainer/BtnNewGame
@onready var btn_continue: Button = $CenterContainer/VBoxContainer/BtnContinue
@onready var btn_settings: Button = $CenterContainer/VBoxContainer/BtnSettings
@onready var btn_quit: Button = $CenterContainer/VBoxContainer/BtnQuit


func _ready() -> void:
	# Nearest-фильтрация для пиксельного фона.
	$Background.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST

	# Кнопка "Продолжить" доступна только при наличии сохранения.
	btn_continue.disabled = not FileAccess.file_exists(SAVE_PATH)

	btn_new_game.pressed.connect(_on_new_game_pressed)
	btn_continue.pressed.connect(_on_continue_pressed)
	btn_settings.pressed.connect(_on_settings_pressed)
	btn_quit.pressed.connect(_on_quit_pressed)


func _on_new_game_pressed() -> void:
	get_tree().change_scene_to_file(LEVEL_SCENE)


func _on_continue_pressed() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		push_warning("Сохранение не найдено: %s" % SAVE_PATH)
		return
	# Загрузка выполняется на уровне; здесь просто переходим в сцену уровня.
	get_tree().set_meta("load_on_start", true)
	get_tree().change_scene_to_file(LEVEL_SCENE)


func _on_settings_pressed() -> void:
	get_tree().change_scene_to_file(SETTINGS_SCENE)


func _on_quit_pressed() -> void:
	get_tree().quit()
