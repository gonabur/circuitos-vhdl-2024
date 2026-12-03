# Electrónica Digital – Circuitos en VHDL

<<<<<<< HEAD
Talleres de la materia **Electrónica Digital** (Ingeniería en Computación, Universidad Nacional de Río Negro). Incluye el diseño en VHDL de una **ALU parametrizable de N bits**, primero como circuito combinacional y luego con registros (circuito secuencial).

**Autor del código VHDL:** Gonzalo Aburto  
**Trabajo realizado en el Grupo 14, Comisión 1.** Los informes de cada taller se armaron en grupo.

## Contenido

| Taller | Tema                      | Módulos                                              | Simulación                                             |
| ------ | ------------------------- | ---------------------------------------------------- | ------------------------------------------------------ |
| 2      | Circuitos combinacionales | `funclog_Nbits`, `SumArit_Nbits`, `ALU_Nbits`        | [EDA Playground](https://www.edaplayground.com/x/kLmp) |
| 4      | Circuitos secuenciales    | `reg_nbits`, `ALU_Reg_Nbits` (+ testbench `TB_ALUR`) | [EDA Playground](https://www.edaplayground.com/x/BYNr) |

## Taller 2 – Circuitos combinacionales

Todos los módulos trabajan con números de N bits en complemento a 2.

- **`funclog_Nbits` (módulo lógico):** realiza AND u OR entre `A` y `B`. La entrada `OP` elige la operación (`0` = AND, `1` = OR) y la salida `R` es el resultado de N bits.
- **`SumArit_Nbits` (módulo aritmético):** suma o resta `A` y `B` según `OP` (`0` = suma, `1` = resta). Devuelve el resultado `R` y las flags `ZCVN` (Zero, Carry, Overflow, Negative).
- **`ALU_Nbits`:** instancia el módulo aritmético y el lógico en un solo circuito. Con la entrada de selección de 2 bits elige entre cuatro operaciones y entrega el resultado y las flags `ZCVN` (solo para suma y resta).

|OP|Operación|
|---|---|
|`00`|Suma|
|`01`|Resta|
|`10`|AND|
|`11`|OR|

## Taller 4 – Circuitos secuenciales
=======
## Talleres de la materia \*\*Electrónica Digital\*\* (Ingeniería en Computación, Universidad Nacional de Río Negro). Incluye el diseño en VHDL de una \*\*ALU parametrizable de N bits\*\*, primero como circuito combinacional y luego con registros (circuito secuencial).


## Autor del código VHDL: Gonzalo Aburto  

### Trabajo realizado en el Grupo 14, Comisión 1.\*\* Los informes de cada taller se armaron en grupo.
## Contenido
# | Taller | Tema | Módulos | Simulación |
>>>>>>> 9e5334bdc00652d67db80f7d433e2ae2782a7f13

- **`reg_nbits`:** registro de salida restringida de N bits.
- **`ALU_Reg_Nbits`:** la ALU del taller anterior con registros de N bits en las entradas y control de salida. Se opera con las señales `NroA`, `NroB`, `OP`, `W` (habilitación de los registros de entrada) y `EN_OUT` (habilitación de la salida).
- **`TB_ALUR`:** testbench para simular la ALU con registros.

**Ejemplo de secuencia de activación (4 bits):**

1. Se ingresa 7 en `NroA` (`0111`).
2. Se ingresa −1 en `NroB` (`1111`).
3. Se selecciona la suma (`OP = 00`).
4. Se habilitan los registros de ambos números (`W = 11`).
5. Se habilita la salida (`EN_OUT = 1`).

## Cómo probarlo

1. Abrir el link de EDA Playground del taller que se quiere ver.
2. Elegir un simulador VHDL (por ejemplo GHDL) y ejecutar.
3. Para ver las formas de onda, activar la opción de abrir EPWave después de la ejecución.

También se puede simular localmente con cualquier herramienta compatible con VHDL, como GHDL.

## Estructura sugerida del repositorio

```
taller2-combinacionales/
  funclog_Nbits.vhd
  SumArit_Nbits.vhd
  ALU_Nbits.vhd
taller4-secuenciales/
  reg_nbits.vhd
  ALU_Reg_Nbits.vhd
  TB_ALUR.vhd
README.md
```

## Herramientas

- VHDL
- EDA Playground (simulación en el navegador)