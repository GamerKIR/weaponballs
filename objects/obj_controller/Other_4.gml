var spawnpoints = [];
with (obj_spawnpoint) {
    array_push(spawnpoints, id);
}

spawnshuffle = array_shuffle(spawnpoints); // Перемешать
charshuffle = array_shuffle(global.selected_balls); // На всякий случай

for (var i = 0; i < array_length(charshuffle); i++) {
    var char = charshuffle[i];
    var sp = spawnshuffle[i];

    instance_create_layer(sp.x, sp.y, "Balls", char.object);
}
