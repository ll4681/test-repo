switch (global.state){
	
	case STATES.DEAL:
		break;
	
	case STATES.CHOOSE:
	
	
	//moves the card up if hovering, only works in choose state
	if(in_player_hand && face_up && position_meeting(mouse_x,mouse_y,id) && !me_up){
	former_y = target_y;
	target_y = target_y-15;
	
	me_up=true;
	
} else if (in_player_hand && face_up && position_meeting(mouse_x,mouse_y,id) && me_up){
	
} else if (in_player_hand && face_up && !position_meeting(mouse_x,mouse_y,id)){
	
	me_up = false;
	//target_y = former_y;
	target_y = room_height * 0.8;
	
}
	
	
	if(get_timer()/1000 < Manager.timer) {
			
		} else {
	
			if(in_player_hand && Manager.player_selected == noone){
	
				if(position_meeting(mouse_x,mouse_y,id) && mouse_check_button_pressed(mb_left)){
				//face_up = true;
			
				//select this card
			
				target_x = room_width/3.4 + 1 * Manager.hand_x_offset;
				target_y = room_height*.60;
				
				audio_play_sound(cardflip,1, false);
			
				Manager.player_selected = id;
				Manager.timer = (get_timer() / 1000) + 2000;
			
				//go to compare state after choosing this card
				global.state = STATES.COMPARE;
				}
	
			}
		
		}
		break;
		
	case STATES.COMPARE:
		break;
		
	case STATES.RESOLVE:
		break;
		
	case STATES.RESHUFFLE:
		break;
	
}

//lerp to our target position
if(abs(x-target_x) > 1){
	x = lerp(x,target_x,0.1);
} else {
	x = target_x;
}

if(abs(y-target_y) > 1){
	y = lerp(y,target_y,0.1);
} else {
	y = target_y;
}


/*

	//IN CARD DEPTH LERP, if you want it

if(abs(y+target_depth) < 1){
	depth = lerp(y,target_depth,0.1);
} else {
	depth = target_depth;
}
*/




if(in_player_hand && !face_up){
	
	if(position_meeting(mouse_x,mouse_y,id) && mouse_check_button_pressed(mb_left)){
		face_up = true;
	}
	
}


//adjust_y = target_y-50;


/*
if(in_player_hand && face_up && position_meeting(mouse_x,mouse_y,id) && !me_up){
	former_y = target_y;
	target_y = target_y-15;
	me_up=true;
	
} else if (in_player_hand && face_up && position_meeting(mouse_x,mouse_y,id) && me_up){
	
} else if (in_player_hand && face_up && !position_meeting(mouse_x,mouse_y,id)){
	
	me_up = false;
	//target_y = former_y;
	target_y = room_height * 0.8;
	
}
*/










