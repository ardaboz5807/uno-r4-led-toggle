# One Button, One LED

Press the button once and the LED stays on. Press it again and it turns off.

I built this little project to see what happens under the hood when you read or write a pin on the Arduino UNO R4 Minima. I wrote the GPIO routines in ARM assembly and used C to keep track of the button and LED.

The trick is comparing the current button reading with the previous one. That way, holding the button down counts as a single press. The code doesn't debounce the button yet, so a mechanical switch can sometimes register extra presses.

## Wiring

- **D10** → pushbutton → GND. The internal pull-up is enabled.
- **D12** → 10 kΩ resistor → LED anode (+). The cathode (−) goes to GND.

![Breadboard wiring for the button on D10 and LED on D12](circuit.png)

## Try it

Open `sketch_dec18a/sketch_dec18a.ino` in the Arduino IDE, select **Arduino UNO R4 Minima**, and upload. The diagram shows a classic Uno, but the assembly uses the R4 Minima's registers.
