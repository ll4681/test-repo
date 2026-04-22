player_score = 0;
enemy_score = 0;

Enemy_score_up = function(){
	enemy_score +=1;
	audio_play_sound(enemypoint,1, false);
}


Player_score_up = function(){
	player_score +=1;
	audio_play_sound(pointup,1, false);
}