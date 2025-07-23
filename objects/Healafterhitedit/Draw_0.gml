draw_set_font(HP)
draw_set_halign(fa_left)
draw_set_valign(fa_top)
draw_set_color(c_black)
if damageafterhit = 0
{
draw_set_halign(fa_center)
draw_text(x+396/2,y,"Heal After Hit")
}
else
{
draw_set_halign(fa_center)
draw_text(x+396/2,y,damageafterhit)
}
draw_set_font(Font)
draw_sprite(Minus,0,x-64,y-12)
draw_sprite(Plus,0,x+128*3+12,y-12)