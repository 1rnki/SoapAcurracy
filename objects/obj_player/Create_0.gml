state = player_state_free;


//Armazenando a vida
global.life = 3;


//Armazenando velocidade
velH = 0;
velV = 0;
vel = 6;

//Se a arma não existir, cria uma
if(!instance_exists(obj_weapon1)){
	instance_create_layer(x, y, "Weapon", obj_weapon1);
}
