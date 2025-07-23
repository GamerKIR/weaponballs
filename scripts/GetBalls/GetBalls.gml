// Ресурсы скриптов были изменены для версии 2.3.0, подробности см. по адресу
// https://help.yoyogames.com/hc/en-us/articles/360005277377
function GetBalls(){
	return [Ball_Dagger,Ball_Spear,Ball_Sword,Ball_Custom,Ball_Dummy,Ball_Unarmed]
}
function draw_hitbox(){
	return keyboard_check(vk_f6)
}
function get_balls(){
	return [
    {name:"Dagger", sprite:Ball_DaggerSpr, object:Ball_Dagger},
    {name:"Sword",  sprite:Ball_Sword_Spr, object:Ball_Sword}, // ← Исправлено
    {name:"Spear",  sprite:Ball_SpearSpr,  object:Ball_Spear},
    {name:"Unarmed",sprite:Ball_CustomSpr, object:Ball_Unarmed}
];

}

function array_contains(arr, val) {
    for (var i = 0; i < array_length(arr); i++) {
        if (arr[i] == val) return true;
    }
    return false;
}

function array_delete_value(arr, val) {
    var result = [];
    for (var i = 0; i < array_length(arr); i++) {
        if (arr[i] != val) array_push(result, arr[i]);
    }
    return result;
}
