#include "gpio.h"

int ledzustand = 0;
int vorher = 0;

void programm()
{
    schutz();
    gpioauswaehlen();
    ledauswaehlen();
    tasteauswaehlen();
    ledaus();
}

void steuerung()
{
    int aktuell = knopflesen();

    if (aktuell == 1 && vorher == 0)
    {
        ledzustand = !ledzustand;

        if (ledzustand == 1)
        {
            ledan();
        }
        else
        {
            ledaus();
        }
    }

    vorher = aktuell;
}