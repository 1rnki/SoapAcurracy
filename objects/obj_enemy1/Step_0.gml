

//Coletando posição X e Y do player
var playerX = obj_player.x;
var playerY = obj_player.y;

//Setando a velocidade
speed = 1.6;

//Fazendo com que ele vá em direção ao player ignorando as colisões
mp_potential_step(playerX, playerY, speed, false);

if(vidas <= 0){
	instance_destroy();
}