Damage = 1;
Speed = 2;
Speedplus = 0;
Angle_weapon = 0;
Health = 100
collided_objs = []; // список объектов, с которыми уже была коллизия
collision_targets = GetBalls(); // легко расширяемо
hit_radius = 36; // радиус от центра до кончика оружия
hit_x = x + lengthdir_x(hit_radius+20, Angle_weapon);
hit_y = y + lengthdir_y(hit_radius+20, Angle_weapon);
damageafterhit = 0
speedafterhit = 0
sizeafterhit = 0
size = 0
phy_speed_x = random_range(-5,5)
phy_speed_y = random_range(-5,5)
mouse_prev = {
    prev_x: mouse_tracker.xprevious,
    prev_y: mouse_tracker.yprevious }; // Получаем { prev_x, prev_y }

// Пример использования:
if (mouse_prev.prev_x != mouse_tracker.x) {
    // Мышь сдвинулась по X
    var delta_x = mouse_tracker.x - mouse_prev.prev_x;
	phy_speed_x = delta_x
}
if (mouse_prev.prev_y != mouse_tracker.y) {
    // Мышь сдвинулась по X
    var delta_y = mouse_tracker.y - mouse_prev.prev_y;
	phy_speed_y = delta_y
}