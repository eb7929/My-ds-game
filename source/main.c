#include <nds.h>
#include <stdio.h>

int main(void) {
    // Set up a simple text console on the bottom screen
    consoleDemoInit();

    iprintf("\x1b[10;6HHello from my DS game!");
    iprintf("\x1b[12;4HPress START to exit.");

    while (1) {
        swiWaitForVBlank();
        scanKeys();
        if (keysDown() & KEY_START) break;
    }

    return 0;
}
