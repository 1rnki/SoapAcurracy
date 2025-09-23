weapon_config();

global.weapon_set = 1;



#region Tiros
mouse_click = mouse_check_button(mb_left);
fire_timer += 1; //Incrementando o timer

//Quando Clicar, e o timer der os ticks necessários
if(mouse_click && fire_timer >= fire_rate){
	fire_bullet(); //Chama o script fire_bullet
	fire_timer = 0; //Reseta o Timer
	
}
#endregion