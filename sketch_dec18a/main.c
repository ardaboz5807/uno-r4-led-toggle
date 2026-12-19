#include "gpio.h"

int led_state = 0;
int previous_button_state = 0;

void initialize_gpio()
{
    unlock_pin_config();
    select_led_gpio();
    set_led_output();
    configure_button();
    led_off();
}

void update_led()
{
    int current_button_state = read_button();

    if (current_button_state == 1 && previous_button_state == 0)
    {
        led_state = !led_state;

        if (led_state == 1)
        {
            led_on();
        }
        else
        {
            led_off();
        }
    }

    previous_button_state = current_button_state;
}