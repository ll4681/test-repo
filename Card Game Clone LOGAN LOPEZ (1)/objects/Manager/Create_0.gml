hand_x_offset = 100;
num_cards = 24;
dealing = true;

happened = false;
shufflehappened = false;

shufflecounter = 0;


deck = ds_list_create();
player_hand = ds_list_create();
discard = ds_list_create();

enemy_hand = ds_list_create();

card_not_chosen = true;

enemy_choice = noone;

timer = 0;



for(var _i = 0; _i < num_cards; _i++){
	
	var _new_card = instance_create_layer(x,y,"Instances",Card);
	
	_new_card.face_index = _i % 3;
	_new_card.face_up = false;
	_new_card.in_player_hand = false;
	_new_card.target_x = x;
	_new_card.target_y = y;
	_new_card.target_depth = 0;
	ds_list_add(deck, _new_card);
	
}

randomize();

ds_list_shuffle(deck);



enum STATES {
	
	DEAL,
	CHOOSE,
	COMPARE,
	RESOLVE,
	RESHUFFLE,
	
}

global.state = STATES.DEAL;

player_selected = noone;

hand_x_offsex = 100;

discard_x_position = room_width * 0.85;
	//y offset is calculated based on the size of discard list, the number of cards in the pile
discard_y_position = y - ds_list_size(discard);


for(var i = 0; i < num_cards; i++){
	var _current_card = ds_list_find_value(deck,i);
	_current_card.target_y = y - (2*i);
	_current_card.target_depth = num_cards - i;
}