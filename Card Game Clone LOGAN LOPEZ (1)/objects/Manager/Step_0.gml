switch (global.state){
	
		
	case STATES.DEAL:
	
	//var _player_num = ds_list_size(player_hand);
	
	var _player_hand_count = ds_list_size(player_hand);
	
	var _enemy_hand_count = ds_list_size(enemy_hand);
	
	
	//time to do another thing? ok lets run the code
	if(get_timer()/1000 < timer) {
			
	} else {
	
	
		if (_enemy_hand_count < 3) {
		
			var _dealt_card = ds_list_find_value(deck, ds_list_size(deck) - 1);
		
			ds_list_delete(deck, ds_list_size(deck) - 1);
			ds_list_add(enemy_hand, _dealt_card);
		
		
			_dealt_card.target_x = room_width/3.4 + _enemy_hand_count * hand_x_offset;
			_dealt_card.target_y = room_height * 0.2;
			
			audio_play_sound(cardflip,1, false);
		
			//_dealt_card.face_up = true;
		
			_dealt_card.in_enemy_hand = true;
			
			timer = get_timer()/1000 + 300;
		
			//this connects to the next if statement i.e. (_player_hand_count < 3){
		} else 
	
	
	
		if(_player_hand_count < 3){
		
			var _dealt_card = ds_list_find_value(deck, ds_list_size(deck) - 1);
		
			ds_list_delete(deck, ds_list_size(deck) - 1);
			ds_list_add(player_hand, _dealt_card);
		
		
			_dealt_card.target_x = room_width/3.4 + _player_hand_count * hand_x_offset;
			_dealt_card.target_y = room_height * 0.8;
			
			audio_play_sound(cardflip,1, false);
		
			_dealt_card.face_up = true;
		
			_dealt_card.in_player_hand = true;
			
			timer = get_timer()/1000 + 300;
		} else {
		
			//dealing = false;
			timer = get_timer()/1000 + 1000;
			global.state = STATES.CHOOSE;
	
		}
	
	}
		break;
	
	case STATES.CHOOSE:
	
		if(get_timer()/1000 < timer) {
			
		} else {
	
	
		if(card_not_chosen){
		var _card_num = irandom_range(1,3);
		
		var _card_choice = ds_list_find_value(enemy_hand, _card_num -1);
		
		_card_choice.target_x = room_width/3.4 + 1 * hand_x_offset;
		_card_choice.target_y = room_height*.4;
		
		audio_play_sound(cardflip,1, false);
		
		card_not_chosen = false;
		
		enemy_choice = _card_choice;
		}
		
		}
		
		
		// choose card for AI
		break;
		
	case STATES.COMPARE:
		//compare player card and AI card AND make sure score updates
		
		// 0 paper, 1 scissors, 2 rock
		//beats the number below it
		
		if(get_timer()/1000 < timer) {
		
		//if timer hasn't reached the number set by the card, do nothing
			
		} else if ((get_timer()/1000) < timer + 1000 && !happened) {
			
		//oh, it's been 2 seconds? flip enemy card
		//cards are flipped back down in shuffle step
		
		enemy_choice.face_up = true;
		
		
			
			//face has been up for one second? now run the comparison
		
			if(player_selected.face_index - enemy_choice.face_index = 1 || player_selected.face_index - enemy_choice.face_index = -2){
			
			//player point go up
				Score_Manager.Player_score_up();
			
			} else if (player_selected.face_index - enemy_choice.face_index = 0){
				
			} else {
		
				Score_Manager.Enemy_score_up();
			//enemy point go up
			
			} 
			
			happened = true;
			
		}else if ((get_timer()/1000) > timer + 1000){
		
		
		global.state = STATES.RESOLVE;
		
		}
		break;
		
	case STATES.RESOLVE:
	
		happened = false;
	
		//put cards in discard 
		player_selected = noone; //we are no longer selecting a card; make it empty
		
		card_not_chosen = true;
		
		enemy_choice = noone;
		
		
		_player_hand_count = ds_list_size(player_hand);
		
		_enemy_hand_count = ds_list_size(enemy_hand);
		
		/*
		for(var i = 0; i < ds_list_size(discard); i++){
				var _current_card = ds_list_find_value(discard,i);
				_current_card.target_y = y - (2*i);
				_current_card.target_depth = ds_list_size(discard) - i;
			}
			*/
		
		if(get_timer()/1000 < timer) {
			
		} else {
		
		
			if(_enemy_hand_count > 0 && _enemy_hand_count - _player_hand_count = 0){
			
				var _card = ds_list_find_value(enemy_hand,0);
				ds_list_delete(enemy_hand,0);
				ds_list_add(discard,_card);
			
				_card.in_enemy_hand = false; //no longer in the hand
				_card.face_up = true;
				_card.target_x = discard_x_position;
				_card.target_y = discard_y_position;
				
				audio_play_sound(cardflip,1, false);
				
				timer = get_timer()/1000 + 300;
			
			} else 
		
			if(_player_hand_count > 0){
			
				var _card = ds_list_find_value(player_hand,0);
				ds_list_delete(player_hand,0);
				ds_list_add(discard,_card);
			
				_card.in_player_hand = false; //no longer in the hand
				_card.target_x = discard_x_position;
				_card.target_y = discard_y_position;
				
				audio_play_sound(cardflip,1, false);
				
				timer = get_timer()/1000 + 300;
			
			} else {
				if(ds_list_size(deck) > 0 ){
					global.state = STATES.DEAL;
				} else {
					global.state = STATES.RESHUFFLE;	
				}
			}
		
		}
		
		
		//NOT COMPLETELY WORKING FOR SOME REASON
		for(var i = 0; i < ds_list_size(discard); i++){
				var _current_card = ds_list_find_value(discard,i);
				_current_card.target_y = y - (2*i);
				_current_card.target_depth = ds_list_size(discard) - i;
			}
			
		
		break;
		
	case STATES.RESHUFFLE:
	//show_debug_message("Reshuffling!");
	
	if(get_timer()/1000 < timer) {
			
		} else {
	
			var _card_to_move = ds_list_find_value(discard,ds_list_size(discard)-1);
	
			//var _card_to_move = ds_list_find_value(discard,0);
			if(ds_list_size(discard) > 0){
			
				ds_list_delete(discard,ds_list_size(discard)-1);
				ds_list_add(deck,_card_to_move);
				_card_to_move.target_x = x;
				_card_to_move.target_y = y - (2*ds_list_find_index(deck, _card_to_move));
				_card_to_move.target_depth = -ds_list_find_index(deck, _card_to_move);
				
				_card_to_move.face_up = false;
				
				audio_play_sound(cardflip,1, false);
				
				timer = get_timer()/1000 + 35;
			
			} else if(!shufflehappened){
	
				ds_list_shuffle(deck);
				for(var i = 0; i < num_cards; i++){
					var _current_card = ds_list_find_value(deck,i);
					
					//change to y, not target y
					_current_card.target_y = y - (2*i);
					//_current_card.y = y - (2*i);
					
					//probably just change this to depth
					_current_card.target_depth = num_cards - i;
					//_current_card.depth = num_cards - i;
					
				}
				
				shufflehappened = true;
				
			} else if (shufflecounter < 24) {
				
				
				var _current_flip = ds_list_find_value(deck,shufflecounter);
				_current_flip.target_depth = num_cards - shufflecounter - 100;
				
				
			
				shufflecounter += 1;
				audio_play_sound(cardflip,1, false);
				timer = get_timer()/1000 + 35;
				
			} else if(get_timer()/1000 > timer + 1000){
				shufflecounter = 0;
				shufflehappened = false;
				global.state = STATES.DEAL;
				
			
			}
		
		}
	
		break;
	
	
}





/*
if(dealing){
	
	var _player_hand_count = ds_list_size(player_hand);
	if(_player_hand_count < 3){
		
		var _dealt_card = ds_list_find_value(deck, ds_list_size(deck) - 1);
		
		ds_list_delete(deck, ds_list_size(deck) - 1);
		ds_list_add(player_hand, _dealt_card);
		
		
		
		
		_dealt_card.x = room_width/4 + _player_hand_count * hand_x_offset;
		_dealt_card.y = room_height * 0.8;
		
		_dealt_card.in_player_hand = true;
	} else {
		
		dealing = false;
	
	}
	
} else {
	
}
*/