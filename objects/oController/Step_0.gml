tempo_spawn--;

if (tempo_spawn <= 0)
{
    tempo_spawn = tempo_spawn;

    if (instance_number(oGhost) < max_fantasmas)
    {
        spawnFantasma();
    }
}
