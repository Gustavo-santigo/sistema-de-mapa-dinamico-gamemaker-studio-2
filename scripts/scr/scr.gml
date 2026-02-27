function gerarLabirinto()
{
    var pilha = ds_stack_create();

    var celulaX = 1;
    var celulaY = 1;

    mapa[# celulaX, celulaY] = 0;
    ds_stack_push(pilha, [celulaX, celulaY]);

    while (!ds_stack_empty(pilha))
    {
        var atual = ds_stack_top(pilha);
        celulaX = atual[0];
        celulaY = atual[1];

        var vizinhos = [];

        // checa de 2 em 2 
        if (celulaX > 1 && mapa[# celulaX - 2, celulaY] == 1)
            array_push(vizinhos, [-2, 0]);

        if (celulaX < largura_mapa - 2 && mapa[# celulaX + 2, celulaY] == 1)
            array_push(vizinhos, [2, 0]);

        if (celulaY > 1 && mapa[# celulaX, celulaY - 2] == 1)
            array_push(vizinhos, [0, -2]);

        if (celulaY < altura_mapa - 2 && mapa[# celulaX, celulaY + 2] == 1)
            array_push(vizinhos, [0, 2]);

        if (array_length(vizinhos) > 0)
        {
            var escolha = vizinhos[irandom(array_length(vizinhos) - 1)];

            var meioX = celulaX + escolha[0] div 2;
            var meioY = celulaY + escolha[1] div 2;

            celulaX += escolha[0];
            celulaY += escolha[1];

            mapa[# meioX, meioY] = 0;
            mapa[# celulaX, celulaY] = 0;

            ds_stack_push(pilha, [celulaX, celulaY]);
        }
        else
        {
            ds_stack_pop(pilha);
        }
    }

    ds_stack_destroy(pilha);
}

function criarParedes()
{
    with (oWall) instance_destroy();

    for (var gridX = 0; gridX < largura_mapa; gridX++)
    for (var gridY = 0; gridY < altura_mapa; gridY++)
    {
        if (mapa[# gridX, gridY] == 1)
        {
            var worldX = gridX * tile + tile * 0.5;
            var worldY = gridY * tile + tile * 0.5;

            instance_create_layer(worldX, worldY, "Instances", oWall);
        }
    }
}

function spawnPlayer()
{
    var gridX = 1;
    var gridY = 1;

    var worldX = gridX * tile + tile * 0.5;
    var worldY = gridY * tile + tile * 0.5;

    instance_create_layer(worldX, worldY, "Instances", oPlayer);
}


function spawnSaida()
{
    var worldX = (largura_mapa-2) * tile + (tile * 0.5);
    var worldY = (altura_mapa-2) * tile + (tile * 0.5);

    instance_create_layer(worldX, worldY, "Instances", oExit);
}

function spawnFantasma()
{
    var playerInst = instance_find(oPlayer, 0);
    if (!instance_exists(playerInst)) return;

    for (var tentativa = 0; tentativa < 200; tentativa++)
    {
        var gridX = irandom_range(2, largura_mapa - 3);
        var gridY = irandom_range(2, altura_mapa - 3);

        if (mapa[# gridX, gridY] == 0)
        {
            var worldX = gridX * tile + tile * 0.5;
            var worldY = gridY * tile + tile * 0.5;

            if (point_distance(worldX, worldY, playerInst.x, playerInst.y) > tile * 6)
            {
                instance_create_layer(worldX, worldY, "Instances", oGhost);
                return;
            }
        }
    }
}

function spawnMoedas(quantidade)
{
    var playerInst = instance_find(oPlayer, 0);

    for (var i = 0; i < quantidade; i++)
    {
        for (var tentativa = 0; tentativa < 200; tentativa++)
        {
            var gridX = irandom_range(2, largura_mapa - 3);
            var gridY = irandom_range(2, altura_mapa - 3);

            if (mapa[# gridX, gridY] == 0)
            {
                var worldX = gridX * tile + tile * 0.5;
                var worldY = gridY * tile + tile * 0.5;

                if (!instance_position(worldX, worldY, oWall))
                {
                    if (!instance_position(worldX, worldY, oMoeda))
                    {
                        if (!instance_exists(playerInst) ||
                            point_distance(worldX, worldY, playerInst.x, playerInst.y) > tile * 3)
                        {
                            instance_create_layer(worldX, worldY, "Instances", oMoeda);
                            break;
                        }
                    }
                }
            }
        }
    }
}
