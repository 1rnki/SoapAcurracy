function fire_bullet(){
	//Coletando Posição do mouse
	mousepos = point_direction(obj_player.x, obj_player.y, mouse_x, mouse_y);
	
	switch (global.weapon_set){
	case 1:
		//Variável para criar a instância do tiro
		var shoot = instance_create_layer(x, y, "Weapon", obj_shoot1);
	break;
	
	}
		
		
		
	//A direção e o angulo do tiro vai para aonde o mouse estiver
	shoot.direction = mousepos;
	shoot.image_angle = mousepos;
}

function weapon_config(){
	#region Player info collect

	//Se o obj_player não existir, ele vai se auto-destruir
	if(!instance_exists(obj_player)){
		instance_destroy();
	}

	//Coletando a posição do player
	posCharX = obj_player.x;
	posCharY = obj_player.y;

	#endregion

	#region Fazendo ele apontar para o mouse
	//Coletando a posição do mouse
	var mousepos = point_direction(posCharX, posCharY, mouse_x, mouse_y);


	//Ajustando o ângulo da imagem para a posição do mouse
	if(mousepos > 90 && mousepos < 270){
		image_angle = mousepos + 180; //Ajusta o ângulo para evitar ficar de ponta cabeça
		image_xscale = -1;
	}
	else{
		image_angle = mousepos;
		image_xscale = 1;
	}

	//Variáveis que fazem o objeto seguir o outro, utilizando o lenghtdir, é possível colocar uma distância entre eles
	var followX = posCharX + lengthdir_x(144, mousepos);
	var followY = posCharY + lengthdir_y(144, mousepos);

	//Setando a posição x e y do objeto
	x = followX;
	y = followY;
	#endregion
}