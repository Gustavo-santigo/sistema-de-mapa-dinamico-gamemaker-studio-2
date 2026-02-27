solid = true;

function update_rotation() {
    
    var cs = oController.cell_size;
    
    var gx = x div cs;
    var gy = y div cs;
    
    var grid = oController.maze;
    
    var up    = (gy > 0) && (grid[# gx, gy-1] == 1);
    var down  = (gy < oController.rows-1) && (grid[# gx, gy+1] == 1);
    var left  = (gx > 0) && (grid[# gx-1, gy] == 1);
    var right = (gx < oController.cols-1) && (grid[# gx+1, gy] == 1);
    if (left || right) {
        image_angle = 0;
    }
    
    if (up || down) {
        image_angle = 90;
    }
}


