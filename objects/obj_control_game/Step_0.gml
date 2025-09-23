spawn_tick += 1;


if(spawn_tick >= spawn_timer){
	spawn_enemies();
	spawn_tick = 0;
}

if (global.timer <= 0){
	room_goto(Room3);
}