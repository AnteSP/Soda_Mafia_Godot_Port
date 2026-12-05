extends Control

var end_info = {
	1: { "friendships": ["MRespect"],#MAX OF 2
		"frien_labels": ["Mafia Respect"], 
		"decisions": ["Ch1-GGQuestion"],#MAX OF 3 
		"dec_label": ["Are you scared of me?"],
		"dec_1_opt": ["yes"],
		"dec_2_opt": ["no"],
		"bs_found": "Ch1Demon"}
}

func _ready() -> void:
	await get_tree().create_timer(2).timeout
	$"Back/END OF CH".text = "END OF CHAPTER " + str(Stats.current.get_ch_num())
	$"Back/END OF CH".visible = true
	$Click.play()
	var ch: int = Stats.current.get_ch_num()
	if ch > Stats.last_complete_ch:
		await get_tree().create_timer(2).timeout
		Stats.last_complete_ch = Stats.current.get_ch_num()
		$Back/freeplay.visible = true
		$Click.play()
	if end_info[ch]["friendships"].size() > 0:
		await get_tree().create_timer(2).timeout
		$"Back/Relationship Back/Friendship1".text = end_info[ch]["frien_labels"][0] + ": " + str(Stats.get_friendship(end_info[ch]["friendships"][0]))
		$"Back/Relationship Back/Friendship1".visible = true
		$Click.play()
	if end_info[ch]["friendships"].size() > 1:
		await get_tree().create_timer(2).timeout
		$"Back/Relationship Back/Friendship2".text = end_info[ch]["frien_labels"][1] + ": " + str(Stats.get_friendship(end_info[ch]["friendships"][1]))
		$"Back/Relationship Back/Friendship2".visible = true
		$Click.play()
	await get_tree().create_timer(2).timeout
	$Back/Time.visible = true
	animate_timer($Back/Time,Stats.time_elapsed)
	await get_tree().create_timer(2).timeout
	$"Back/Big Secret".text = "BIG SECRET: FOUND!" if Stats.flags.get(end_info[ch]["bs_found"]) else "BIG SECRET: NOT FOUND"
	$"Back/Big Secret".visible = true
	var response = ""
	if end_info[ch]["decisions"].size() > 0:
		await get_tree().create_timer(2).timeout
		if Stats.get_decision(end_info[ch]["decisions"][0]) == "":
			response = "*Decision not found"
		else:
			response = end_info[ch]["dec_1_opt"][0] if Stats.get_decision(end_info[ch]["decisions"][0])=="1" else end_info[ch]["dec_2_opt"][0]
		$"Back/Relationship Back2/Decision1".text = end_info[ch]["dec_label"][0] + ": " + response
		$"Back/Relationship Back2/Decision1".visible = true
		$Click.play()
	if end_info[ch]["decisions"].size() > 1:
		await get_tree().create_timer(2).timeout
		if Stats.get_decision(end_info[ch]["decisions"][1]) == "":
			response = "*Decision not found"
		else:
			response = end_info[ch]["dec_1_opt"][1] if Stats.get_decision(end_info[ch]["decisions"][1])=="1" else end_info[ch]["dec_2_opt"][1]
		$"Back/Relationship Back2/Decision2".text = end_info[ch]["dec_label"][1] + ": " + response
		$"Back/Relationship Back2/Decision2".visible = true
		$Click.play()
	if end_info[ch]["decisions"].size() > 2:
		await get_tree().create_timer(2).timeout
		if Stats.get_decision(end_info[ch]["decisions"][2]) == "":
			response = "*Decision not found"
		else:
			response = end_info[ch]["dec_1_opt"][2] if Stats.get_decision(end_info[ch]["decisions"][2])=="1" else end_info[ch]["dec_2_opt"][2]
		$"Back/Relationship Back2/Decision3".text = end_info[ch]["dec_label"][2] + ": " + response
		$"Back/Relationship Back2/Decision3".visible = true
		$Click.play()

func animate_timer(label: RichTextLabel, target_seconds: float) -> void:
	var animation_time: float = remap( target_seconds, 120.0, 7200.0, 1.0, 4.0 )
	animation_time = clamp(animation_time, 1.0, 4.0)
	var tween := create_tween()
	tween.set_trans(Tween.TRANS_LINEAR)
	tween.set_ease(Tween.EASE_IN_OUT)
	var sound_timer := get_tree().create_timer(0.1)

	tween.tween_method(
		func(value: float):
			
			var total_seconds := int(value)
			@warning_ignore("integer_division")
			var hours := total_seconds / 3600
			@warning_ignore("integer_division")
			var minutes := (total_seconds % 3600) / 60
			var seconds := total_seconds % 60

			if hours > 0:
				label.text = "TIME: %d:%02d:%02d" % [hours, minutes, seconds]
			else:
				label.text = "TIME: %02d:%02d" % [minutes, seconds],

		0.0,
		target_seconds,
		animation_time
	)
	while tween.is_running():
		$TimerAudio.play()
		await sound_timer.timeout
		sound_timer = get_tree().create_timer(0.08)
