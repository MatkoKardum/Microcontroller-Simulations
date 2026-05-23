# Microcontroller-Simulations

PIC16F and ATmega328P microcontroller projects programmed in **Flowcode** and simulated in **Proteus**. Covers embedded control topics including motor control, display interfacing, counters, timers, ADC, and sequential automation.

---

## Tools Used

- **Flowcode** — graphical microcontroller programming (`.fcf`, `.fcfx`)
- **Proteus** — circuit simulation and virtual microcontroller testing (`.pdsprj`)

---

## Repository Structure

```
Microcontroller-Simulations/
├── stopwatch/
├── traffic_light/
├── turn_signal/
├── adc_pwm/
├── adc_timer/
├── car_wash/
├── counter_9999/
├── counter_up_down_7seg/
├── counter_up_down_manual_7seg/
├── dc_motor_mini/
├── dc_motor_speed_direction/
├── keypad/
├── knight_rider/
├── staircase_lighting/
├── stepper_motor/
├── pdf/                  # Reference datasheets
└── screenshots/
```

---

## Projects

| Project | MCU | Description | Screenshot |
|---|---|---|---|
| `stopwatch` | ATmega328P | Digital stopwatch with start/stop/reset buttons and 4-digit 7-segment display | ![](screenshots/stopwatch.PNG) |
| `traffic_light` | PIC16F877 | 3-LED traffic light FSM — red, yellow, green sequential state machine | ![](screenshots/traffic_light.PNG) |
| `turn_signal` | PIC16F877 | Automotive turn signal blinker — left, right and hazard modes with 4 LEDs | ![](screenshots/turn_signal.PNG) |
| `adc_pwm` | PIC16F877A | Potentiometer ADC input mapped to PWM output controlling motor speed via BC547 transistor bridge | ![](screenshots/adc_pwm.PNG) |
| `adc_timer` | PIC16F877 | ADC-triggered timer with LCD display and relay output — activates load when threshold is reached | ![](screenshots/adc_timer_on.PNG) |
| `car_wash` | PIC16F877 | Automated car wash sequence controller — wash programs (0.5KM, 1KM, 2KM), rinse, stop and reset via buttons, status on LCD | ![](screenshots/car_wash.PNG) |
| `counter_9999` | ATmega328P | 4-digit up counter 0000–9999 on 7-segment display with button input | ![](screenshots/counter_9999.PNG) |
| `counter_up_down_7seg` | PIC16F877 | Single 7-segment up/down counter with automatic increment/decrement | ![](screenshots/counter_up_down_7seg.PNG) |
| `counter_up_down_manual_7seg` | PIC16F877 | Manual up/down counter on 7-segment display with UP and DOWN push buttons | ![](screenshots/counter_up_down_7seg_manual.PNG) |
| `dc_motor_mini` | PIC16F877 | Minimal DC motor control — single LED output indicating motor state | ![](screenshots/dc_motor_mini.PNG) |
| `dc_motor_speed_direction` | PIC16F877 | DC motor speed and direction control via L293D driver — CW, CCW, STOP, SPEED UP, SPEED DOWN buttons with LCD feedback | ![](screenshots/dc_motor_speed_direction_control.PNG) |
| `keypad` | PIC16F877 | 4×4 matrix keypad input — reads pressed key and displays value on LCD | ![](screenshots/keypad.PNG) |
| `knight_rider` | PIC16F877 | Knight Rider LED chaser effect — 8 LEDs scanning back and forth | ![](screenshots/knight_rider.PNG) |
| `staircase_lighting` | PIC16F877 | Staircase automatic lighting controller — single button trigger with timed relay output | ![](screenshots/staircase_lighting.PNG) |
| `stepper_motor` | PIC16F877 | Dual-axis stepper motor control via L293D drivers — X/Y axis positioning with LCD display, CW/CCW/STOP and speed control | ![](screenshots/stepper.PNG) |

---

## Author

**Matej Kardum**
GitHub: [github.com/MatkoKardum](https://github.com/MatkoKardum)
