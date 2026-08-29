extends AudioStreamPlayer2D

const level_music = preload("res://main_music.mp3")

func _play_music(music: AudioStream, volume = 0.0):
	if not stream == music:
		stream = music
		volume_db = volume
		play()
		
func play_music_level():
	_play_music(level_music)

func play_FX(new_stream: AudioStream, volume = 0.0):
	var fx_player = AudioStreamPlayer2D.new()
	fx_player.stream = new_stream
	fx_player.name = "FX_Player"
	fx_player.volume_db = volume
	add_child(fx_player)
	fx_player.play()
	
	await fx_player.finished

	fx_player.queue_free()
