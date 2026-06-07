# Control de Motor a Pasos con FPGA (VHDL)

Proyecto desarrollado en VHDL para una FPGA Altera Cyclone II EP2C5T144, capaz de controlar el sentido y la velocidad de giro de un motor paso a paso 28BYJ-48 mediante una máquina de estados finitos (FSM) y un divisor de frecuencia configurable.

## Descripción

El sistema implementa el control de un motor paso a paso utilizando lógica digital programable. El diseño permite:

- Controlar el sentido de giro (horario y antihorario).
- Ajustar la velocidad mediante un divisor de frecuencia.
- Generar la secuencia de activación de bobinas mediante una máquina de estados.
- Implementar y validar el diseño tanto en simulación como en hardware real.

## Hardware Utilizado

- FPGA Altera Cyclone II EP2C5T144
- Motor paso a paso 28BYJ-48
- Driver L293D
- Dip Switch
- Protoboard
- Resistencias de 1 kΩ

## Tecnologías

- VHDL
- Quartus II
- FPGA Cyclone II

## Arquitectura del Proyecto

El sistema está compuesto por:

1. Divisor de frecuencia configurable.
2. Máquina de estados finitos (FSM).
3. Módulo de control de dirección.
4. Generador de secuencia para el motor.
5. Interfaz de entrada mediante switches.

## Funcionamiento

1. El usuario selecciona la velocidad mediante los switches.
2. El divisor de frecuencia genera la señal de control.
3. La FSM determina la secuencia de excitación.
4. El driver L293D amplifica las señales de la FPGA.
5. El motor gira en la dirección seleccionada.

## Resultados

Se comprobó el control correcto del sentido de giro y de la velocidad del motor mediante hardware real. El proyecto permitió validar conceptos de:

- Máquinas de estados finitos.
- Diseño digital secuencial.
- Control de actuadores mediante FPGA.
- Integración de hardware y lógica programable.

## Estructura del Repositorio

```
motor-a-pasos-fpga/
│
├── stepper_motor.vhd
├── stepper_motor.qpf
├── stepper_motor.qsf
├── README.md
└── docs/
```

## Autor

José Uriel Villalobos Medina

Ingeniería en Sistemas Digitales