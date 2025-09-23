function spawn_enemies(){
	randomize();
	//Setando os valores para eles não sairem do espaço de jogo
	var min_x = 1024;
	var max_x = 4447;
	var min_y = 512;
	var max_y = 2559;
	
	var distance = 200;
	//Coletando Posição do Player
	var player_x = obj_player.x;
	var player_y = obj_player.y;
	
	var max_spawn = 20;
	
	if(instance_number(obj_enemy1) < max_spawn){
	//faça
	do {
		//Posição de spawn randomizada
		var spawn_x = irandom_range(min_x, max_x);
		var spawn_y = irandom_range(min_y, max_y);
		
		
	} 
	//Até a distância do player ser maior que a variável distance do spawn do inimigo
	until(point_distance(player_x, player_y, spawn_x, spawn_y) > distance); 

	//Criar a instância do inimigo
	var enemies = instance_create_layer(spawn_x, spawn_y, "enemies", obj_enemy1);
	}

}