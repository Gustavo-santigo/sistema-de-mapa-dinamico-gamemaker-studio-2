if (instance_exists(alvo))
{
    var dir = point_direction(x, y, alvo.x, alvo.y);
    var dist = point_distance(x, y, alvo.x, alvo.y);

    if (dist > 4)
    {
        x += lengthdir_x(velocidade, dir);
        y += lengthdir_y(velocidade, dir);
    }
}
