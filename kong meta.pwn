by kong meta

#include <a_samp>

new PlayerText:StatusHUD[MAX_PLAYERS][5];

new const HUD_NAMES[5][16] =
{
    "FPS : 60",
    "PING : --MS",
    "PL : 22%",
    "CPU : 4%",
    "GPU : 29%"
};

public OnPlayerConnect(playerid)
{
    new Float:x = 5.0;

    for(new i = 0; i < 5; i++)
    {
        StatusHUD[playerid][i] =
            CreatePlayerTextDraw(playerid, x, 5.0, HUD_NAMES[i]);

        PlayerTextDrawFont(playerid, StatusHUD[playerid][i], 1);
        PlayerTextDrawLetterSize(playerid, StatusHUD[playerid][i], 0.20, 1.0);
        PlayerTextDrawColor(playerid, StatusHUD[playerid][i], 0xFFFFFFFF);
        PlayerTextDrawSetOutline(playerid, StatusHUD[playerid][i], 1);

        PlayerTextDrawUseBox(playerid, StatusHUD[playerid][i], 1);
        PlayerTextDrawBoxColor(playerid, StatusHUD[playerid][i], 0x171717DD);
        PlayerTextDrawTextSize(playerid, StatusHUD[playerid][i], 120.0, 20.0);

        PlayerTextDrawShow(playerid, StatusHUD[playerid][i]);

        x += 127.0;
    }

    return 1;
}

public OnPlayerUpdate(playerid)
{
    new str[32];

    format(str, sizeof(str), "PING : %dMS",
        GetPlayerPing(playerid));

    PlayerTextDrawSetString(playerid, StatusHUD[playerid][1], str);

    return 1;
}