extends Control
## Экран настроек: громкость (Master/Music/SFX), полноэкранный режим.
## Значения применяются сразу и сохраняются через autoload SettingsManager.

const MAIN_MENU_SCENE := "res://scenes/MainMenu.tscn"

@onready var slider_master: HSlider = $CenterContainer/VBoxContainer/RowMaster/SliderMaster
@onready var slider_music: HSlider = $CenterContainer/VBoxContainer/RowMusic/SliderMusic
@onready var slider_sfx: HSlider = $CenterContainer/VBoxContainer/RowSfx/SliderSfx
@onready var val_master: Label = $CenterContainer/VBoxContainer/RowMaster/ValMaster
@onready var val_music: Label = $CenterContainer/VBoxContainer/RowMusic/ValMusic
@onready var val_sfx: Label = $CenterContainer/VBoxContainer/RowSfx/ValSfx
@onready var chk_fullscreen: CheckBox = $CenterContainer/VBoxContainer/ChkFullscreen
@onready var btn_back: Button = $CenterContainer/VBoxContainer/BtnBack


func _ready() -> void:
	# Nearest-фильтрация для пиксельного фона.
	$Background.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST

	# Инициализация элементов сохранёнными значениями.
	slider_master.value = SettingsManager.master_volume * 100.0
	slider_music.value = SettingsManager.music_volume * 100.0
	slider_sfx.value = SettingsManager.sfx_volume * 100.0
	chk_fullscreen.button_pressed = SettingsManager.fullscreen
	_update_label(val_master, slider_master.value)
	_update_label(val_music, slider_music.value)
	_update_label(val_sfx, slider_sfx.value)

	slider_master.value_changed.connect(_on_master_changed)
	slider_music.value_changed.connect(_on_music_changed)
	slider_sfx.value_changed.connect(_on_sfx_changed)
	chk_fullscreen.toggled.connect(_on_fullscreen_toggled)
	btn_back.pressed.connect(_on_back_pressed)


func _on_master_changed(value: float) -> void:
	SettingsManager.master_volume = value / 100.0
	SettingsManager.set_bus_volume("Master", SettingsManager.master_volume)
	SettingsManager.save_settings()
	_update_label(val_master, value)


func _on_music_changed(value: float) -> void:
	SettingsManager.music_volume = value / 100.0
	SettingsManager.set_bus_volume("Music", SettingsManager.music_volume)
	SettingsManager.save_settings()
	_update_label(val_music, value)


func _on_sfx_changed(value: float) -> void:
	SettingsManager.sfx_volume = value / 100.0
	SettingsManager.set_bus_volume("SFX", SettingsManager.sfx_volume)
	SettingsManager.save_settings()
	_update_label(val_sfx, value)


func _on_fullscreen_toggled(enabled: bool) -> void:
	SettingsManager.set_fullscreen(enabled)


func _update_label(label: Label, value: float) -> void:
	label.text = "%d%%" % int(round(value))


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file(MAIN_MENU_SCENE)
