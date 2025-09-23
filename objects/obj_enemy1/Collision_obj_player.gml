global.life--;
instance_destroy();

if(global.life <= 0){
	instance_destroy(other);
}