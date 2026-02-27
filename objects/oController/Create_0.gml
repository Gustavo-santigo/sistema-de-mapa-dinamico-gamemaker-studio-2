audio_stop_all();
audio_play_sound(msc2, 1, true);

tilemap_id = layer_tilemap_get_id("Tiles_1");

tile = 16;

largura_mapa = 61;
altura_mapa = 61;

room_width  = largura_mapa * tile;
room_height = altura_mapa * tile;

randomize();

mapa = ds_grid_create(largura_mapa, altura_mapa);
ds_grid_set_region(mapa, 0, 0, largura_mapa-1, altura_mapa-1, 1);

gerarLabirinto();
criarParedes();
spawnPlayer();
spawnSaida();
spawnMoedas(20);
gpu_set_texfilter(false);
window_set_fullscreen(true);

fantasmas_iniciais = 3;
max_fantasmas = 8;

tempo_spawn = room_speed * 6;
timer_spawn = tempo_spawn;

for (var i = 0; i < fantasmas_iniciais; i++)
{
    spawnFantasma();
}
