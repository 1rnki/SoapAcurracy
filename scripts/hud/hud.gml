function hud(){
	
	//Configurando a fonte
	draw_set_color(c_white);
	draw_set_halign(fa_left);
	draw_set_valign(fa_center);
	draw_set_font(ft_score);


	draw_text(10, 20, "Timer: " + string(global.timer));
	draw_text(10, 55, "Coins: " + string(global.coins));
	draw_text(10, 90, "Level: " + string(global.level));
	draw_text(10, 125, "Life: " + string(global.life));
	
}