//Caso o obj_player não exista, o jogo fecha
if(!instance_exists(obj_player)){
	exit;
}

//Eixos X e Y Fazendo uma transição suave
x= lerp(x, obj_player.x, 0.1);
y= lerp(y, obj_player.y, 0.1);

//Setando a camera do viewport 0
camera_set_view_pos(view_camera[0], x-width_cam/2, y-height_cam/2);

