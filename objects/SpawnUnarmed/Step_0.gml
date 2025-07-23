// Создаем событие Step
if (mouse_check_button_pressed(mb_left)) {
    // Проверяем, находится ли курсор в пределах объекта
    if (position_meeting(mouse_x, mouse_y, id)) {
    }
}
// Создаем событие Step
if (mouse_check_button_pressed(mb_left)) {
    // Проверяем, находится ли курсор в пределах объекта
	if (position_meeting(mouse_x, mouse_y, id)) {
    waiting = true
	}
}
if (mouse_check_button_released(mb_left) and waiting)
{
        instance_create_depth(mouse_x,mouse_y,0,Ball_Unarmed)
		waiting = false
}