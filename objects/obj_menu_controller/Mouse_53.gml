
// Предположим, у каждого персонажа есть x,y позиция для отображения в меню
for (var i = 0; i < array_length(balls); i++) {
    var bx = (530 + i * 100)-32; // позиция по X
    var by = 200-32;           // позиция по Y
    var bw = 64;
    var bh = 64;
    if (mouse_x > bx && mouse_x < bx + bw && mouse_y > by && mouse_y < by + bh) {
        var char = balls[i];
        if !(array_contains(selected_balls, char)) {
            array_push(selected_balls, char); // добавить
        }
    }
}

// Обновить видимость кнопки
button_play_visible = array_length(selected_balls) >= 2;
	x1 = 625
	x2 = x1+100
	y1 = 400
	y2 = y1+50
if (button_play_visible &&
    mouse_x > x1 && mouse_x < x2 &&
    mouse_y > y1 && mouse_y < y2 ) {
    
    global.selected_balls = selected_balls; // сохранить глобально
    room_goto(Room1);
}
