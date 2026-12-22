extends Node
## Autoload: хранение и применение настроек (громкость шин, полноэкранный режим).
## Сохраняет в user://settings.cfg, применяет при старте игры.

const SETTINGS_PATH := "user://settings.cfg"
const SECTION_AUDIO := "audio"
const SECTION_WINDOW := "window"

var master_volume := 1.0   # 0.0 .. 1.0
var music_volume := 1.0
var sfx_volume := 1.0
var fullscreen := false


func _ready() -> void:
	load_settings()
	_ensure_audio_buses()
	apply_all()


func load_settings() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SETTINGS_PATH) != OK:
		return  # файла нет — используем значения по умолчанию
	master_volume = clampf(cfg.get_value(SECTION_AUDIO, "master", 1.0), 0.0, 1.0)
	music_volume = clampf(cfg.get_value(SECTION_AUDIO, "music", 1.0), 0.0, 1.0)
	sfx_volume = clampf(cfg.get_value(SECTION_AUDIO, "sfx", 1.0), 0.0, 1.0)
	fullscreen = bool(cfg.get_value(SECTION_WINDOW, "fullscreen", false))


func save_settings() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value(SECTION_AUDIO, "master", master_volume)
	cfg.set_value(SECTION_AUDIO, "music", music_volume)
	cfg.set_value(SECTION_AUDIO, "sfx", sfx_volume)
	cfg.set_value(SECTION_WINDOW, "fullscreen", fullscreen)
	var err := cfg.save(SETTINGS_PATH)
	if err != OK:
		push_warning("Не удалось сохранить настройки: %s" % error_string(err))


func apply_all() -> void:
	_ensure_audio_buses()
	set_bus_volume("Master", master_volume)
	set_bus_volume("Music", music_volume)
	set_bus_volume("SFX", sfx_volume)
	_set_window_mode(fullscreen)


func set_bus_volume(bus_name: String, linear: float) -> void:
	var idx := AudioServer.get_bus_index(bus_name)
	if idx == -1:
		return
	AudioServer.set_bus_volume_db(idx, linear_to_db(clampf(linear, 0.0001, 1.0)))
	AudioServer.set_bus_mute(idx, linear <= 0.0)


func set_fullscreen(enabled: bool) -> void:
	fullscreen = enabled
	_set_window_mode(enabled)
	save_settings()


func _set_window_mode(enabled: bool) -> void:
	if enabled:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)


func _ensure_audio_buses() -> void:
	for bus_name in ["Music", "SFX"]:
		if AudioServer.get_bus_index(bus_name) == -1:
			AudioServer.add_bus()
			var idx := AudioServer.bus_count - 1
			AudioServer.set_bus_name(idx, bus_name)
			# Новые шины отправляют сигнал в Master (индекс 0).
			AudioServer.set_bus_send(idx, "Master")
