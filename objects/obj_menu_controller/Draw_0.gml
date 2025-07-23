draw_set_font(Font_1)
draw_set_color(c_black)
draw_text(50, 50, "Select at Least 2 Characters:");
draw_set_color(c_white)
draw_set_alpha(1)

for (var i = 0; i < array_length(balls); i++) {
    var bx = 530 + i * 100;
    var by = 200;
	draw_set_alpha(1)
	draw_set_color(c_white)
    var char = balls[i];
    draw_sprite(char.sprite, 0, bx, by);
	draw_set_color(c_black)
	draw_text(bx-32, by+32, char.name);

    // Подсветка, если выбран
    if (array_contains(selected_balls, char)) {
		draw_set_alpha(0.5)
		draw_set_color(c_green)
        draw_rectangle(bx-2-32, by-2-32, bx+66-32, by+66-32, false);
    }
}
draw_set_alpha(1)
draw_set_color(c_white)
// Кнопка Play
if (button_play_visible) {
	x1 = 625
	x2 = x1+100
	y1 = 400
	y2 = y1+50
	draw_set_color(c_black)
    draw_rectangle(x1, y1, x2, y2, false);
	draw_set_color(c_white)
    draw_text(x1+30, y1+5, "Play");
}
