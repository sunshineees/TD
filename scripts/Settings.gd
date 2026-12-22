extends Control
## Экран настроек (заглушка). Кнопка "Назад" возвращает в главное меню.

const MAIN_MENU_SCENE := "res://scenes/MainMenu.tscn"

@onready var btn_back: Button = $CenterContainer/VBoxContainer/BtnBack


func _ready() -> void:
	btn_back.pressed.connect(_on_back_pressed)


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file(MAIN_MENU_SCENE)
