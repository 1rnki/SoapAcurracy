function player_state_free(){
	#region Keys
	//Verificando se as teclas foram apertadas
	key_up = keyboard_check(ord("W"));
	key_down = keyboard_check(ord("S"));
	key_left = keyboard_check(ord("A"));
	key_right = keyboard_check(ord("D"));
	
	#endregion
	//Setando a mesma velocidade para ambos os eixos
	velH = (key_right - key_left) * vel;
	velV = (key_down - key_up) * vel;
	
	#region Corrigindo Velocidade Diagonal
	if(key_left and key_up){
		vel = 5;
	}
	else if(key_left and key_down){
		vel = 5;
	}
	else if(key_right and key_up){
	vel = 5;
	}
	else if(key_right and key_down){
	vel = 5;
	}
	else{
		vel = 6;
	}
	
	#endregion
	
	#region Mudando para qual lado o personagem olha de acordo com o mouse
	//Variável coletando posição do mouse
	var angle = point_direction(x, y, mouse_x, mouse_y);

	if(angle > 45 && angle < 135){
		// Virar para cima
		sprite_index = spr_player_up;
	}
	else if(angle > 135 && angle < 225){
		// Virar para baixo
		sprite_index = spr_player_left;
	}
	else if(angle > 225 && angle < 315){
		//Virar para baixo
		sprite_index = spr_player_down;
	}
	else{
		//Virar para direita
		sprite_index = spr_player_right;
		//Está no else, pois ele está entre 45 e 315 no ciclo trigonometrico
	}
	#endregion

	#region Colisao
	if(place_meeting(x + velH, y, obj_collisor)){
		while(!place_meeting(x + sign(velH), y, obj_collisor)){
			x += sign(velH);
		}
		velH = 0;
	}
	if(place_meeting(x, y + velV, obj_collisor)){
		while(!place_meeting(x, y + sign(velV), obj_collisor)){
			y += sign(velV);
		}
		velV = 0;
	}
	#endregion
	
	//Setando a Velocidade Horizontal e Vertical
	x+= velH;
	y+= velV;
	

}

function player_state_dash(){
	//test 2
}