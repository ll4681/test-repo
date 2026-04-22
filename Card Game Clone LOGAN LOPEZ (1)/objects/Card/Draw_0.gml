if(abs(depth-target_depth) > 1){
	
	depth = lerp(depth,target_depth,0.1);
	
} else {
	
	depth = target_depth;
	
}


depth = target_depth;

if(face_index == 0) sprite_index = spr_paper;
if(face_index == 1) sprite_index = spr_scissors;
if(face_index == 2) sprite_index = spr_rock;

if(face_up == false) sprite_index = spr_card;

draw_sprite(sprite_index, image_index, x, y);