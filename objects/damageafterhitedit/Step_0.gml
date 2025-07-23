if mouse_x > x - 64 and mouse_x < x and mouse_y > y - 12 and mouse_y < y + 52 and mouse_check_button_pressed(mb_left)
{
	damageafterhit -= 1
}
if mouse_x > x + 396 and mouse_x < x + 396+64 and mouse_y > y - 12 and mouse_y < y + 52 and mouse_check_button_pressed(mb_left)
{
	damageafterhit += 1
}
if instance_exists(Ball_Custom)
Ball_Custom.damageafterhit = damageafterhit