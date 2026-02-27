var cam_inst = instance_find(oCamera, 0);

if (!moving)
{
    var input_x = keyboard_check(ord("D")) - keyboard_check(ord("A"));
    var input_y = keyboard_check(ord("S")) - keyboard_check(ord("W"));

    if (input_x != 0 || input_y != 0)
    {
        var next_x = x + input_x * gridSize;
        var next_y = y + input_y * gridSize;

        if (!place_meeting(next_x, next_y, oWall))
        {
            targetX = next_x;
            targetY = next_y;
            moving = true;
        }
    }
}
else
{
    x = lerp(x, targetX, spd / gridSize);
    y = lerp(y, targetY, spd / gridSize);

    if (point_distance(x, y, targetX, targetY) < 0.5)
    {
        x = targetX;
        y = targetY;
        moving = false;
    }
}

if (instance_exists(cam_inst))
{
    var target_scale = cam_inst.map ? mapScale : scale;
    current_scale = lerp(current_scale, target_scale, 0.1);

    image_xscale = sign(image_xscale) * current_scale;
    image_yscale = current_scale;


    depth = cam_inst.map? mapDepth : startDepth;
}
gridx = floor(x / 16);
gridy = floor(y / 16);
if (abs(x - startX) > 0)
{
    image_xscale = sign(x - startX) * abs(image_xscale);
}

startX = x;