gridSize = 16;
cell_size = 16

moving = false;

targetX = x;
targetY = y;

spd = 12;

scale = 1;
mapScale = 12;
current_scale = 1;

startDepth = depth;
mapDepth = -100000;

x = round(x / gridSize) * gridSize;
y = round(y / gridSize) * gridSize;

targetX = x;
targetY = y;

gridx = floor(x / cell_size);
gridy = floor(y / cell_size);

startX = x;

pontos = 0;
