extends Node2D
## Заглушка игрового уровня. Игровой процесс будет добавлен позже.

const SAVE_PATH := "user://savegame.dat"
const MAIN_MENU_SCENE := "res://scenes/MainMenu.tscn"


func _ready() -> void:
	# Если пришли через "Продолжить игру" — здесь будет загрузка сохранения.
	if get_tree().get_meta("load_on_start", false):
		get_tree().set_meta("load_on_start", false)
		_load_game()


func _load_game() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		push_warning("Файл сохранения не найден.")
		return
	# Логика загрузки появится вместе с игровым процессом.


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file(MAIN_MENU_SCENE)
