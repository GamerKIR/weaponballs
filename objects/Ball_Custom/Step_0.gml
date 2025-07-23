if Health > 0
{
// Update Angle
Angle_weapon -= (Speed + Speedplus) * 4;
// Coordinates of end of weapon
hit_x = x + lengthdir_x((hit_radius+40), Angle_weapon);
hit_y = y + lengthdir_y((hit_radius+40), Angle_weapon);

// Check collision
for (var i = 0; i < array_length(collision_targets); i++) {
    var target = collision_targets[i];

    // Get instance and detect is it collides with hitbox
    var inst = instance_place(hit_x, hit_y, target);

    if (inst != noone) {
        if (!array_contains(collided_objs, inst.id)) {
            if inst.Health > 0
			{
			// Collision Code
			inst.id.Health -= Damage
			Damage += damageafterhit
			Speedplus += speedafterhit
			size += sizeafterhit
			Health += Hpafterhit
			hit_radius = size*32
			show_debug_message("Custom Damage: "+string(Damage))
			show_debug_message("Custom Speed: "+string(Speed+Speedplus))
            array_push(collided_objs, inst.id);
			}
        }
    } else {
        for (var j = 0; j < array_length(collided_objs); j++) {
            var old_id = collided_objs[j];
            if (!instance_exists(old_id)) {
                array_delete(collided_objs, j, 1);
                j--;
            } else if (instance_place(hit_x, hit_y, old_id) == noone) {
                array_delete(collided_objs, j, 1);
                j--;
            }
        }
    }
}
}
else if room = Room1
{
phy_active = false
}
else if room = EditorRoom
{
instance_destroy()
}

if keyboard_check_pressed(vk_tab)
{
game_set_speed(fps*2,gamespeed_fps)
}
if keyboard_check_pressed(vk_backspace)
{
game_set_speed(fps/2,gamespeed_fps)
}

