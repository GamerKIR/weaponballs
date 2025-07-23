if Health > 0
{
draw_set_color(c_white)
//draw_sprite_ext(Sword, 0, x, y, 1, 1, Angle_weapon-40, c_white, 1);
draw_self();
draw_set_font(HP)
draw_set_halign(fa_center)
draw_set_valign(fa_center)


// Для отладки: отрисуем hitbox
draw_set_color(c_black)
draw_text(x,y,string(Health))
if draw_hitbox()
draw_circle(hit_x, hit_y, hit_radius, false);
}

draw_set_font(Font_1)
if room = Room1
{
xx = 848
yy = 105
}
else if room = EditorRoom
{
xx = x
yy = y - 40
}
text = "Speed/Damage: "+string(Damage)
col1 = c_black
col2 = c_gray
//draw_text(448, 634, "Speed: "+string(Speed+Speedplus))
draw_set_colour(col1);
draw_text(xx-1,yy-1,text);
draw_text(xx-1,yy+1,text);
draw_text(xx+1,yy+1,text);
draw_text(xx+1,yy-1,text);
draw_set_colour(col2);
draw_text(xx,yy,text);