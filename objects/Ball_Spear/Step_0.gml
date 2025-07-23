if Health > 0
{
// Обновляем угол оружия
Angle_weapon -= (Speed + Speedplus) * 4;

// Вычисляем координаты "кончика" оружия
hit_x = x + lengthdir_x(hit_radius+40, Angle_weapon);
hit_y = y + lengthdir_y(hit_radius+40, Angle_weapon);

// Проверка столкновений
for (var i = 0; i < array_length(collision_targets); i++) {
    var target = collision_targets[i];

    // Получаем экземпляр, если он есть на сцене и касается hitbox
    var inst = instance_place(hit_x, hit_y, target);

    if (inst != noone) {
        if (!array_contains(collided_objs, inst.id)) {
			if inst.Health > 0
			{
            // Новое столкновение!
			inst.id.Health -= Damage
			Speed += inst.id.Speed - inst.id.Speed * .99
			Speedplus += inst.id.Speedplus - inst.id.Speedplus * .75
			inst.id.Speed *= .9
			inst.id.Speedplus *= .5
			show_debug_message(inst.id.Speed, inst.id.Speedplus)
            array_push(collided_objs, inst.id);
			}
        }
    } else {
        // Если объект раньше сталкивался, но теперь нет — удаляем из списка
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