# \# Electrónica Digital – Circuitos en VHDL

# 

# Talleres de la materia \*\*Electrónica Digital\*\* (Ingeniería en Computación, Universidad Nacional de Río Negro). Incluye el diseño en VHDL de una \*\*ALU parametrizable de N bits\*\*, primero como circuito combinacional y luego con registros (circuito secuencial).

# 

# \*\*Autor del código VHDL:\*\* Gonzalo Aburto  

# \*\*Trabajo realizado en el Grupo 14, Comisión 1.\*\* Los informes de cada taller se armaron en grupo.

# 

# \## Contenido

# 

# | Taller | Tema | Módulos | Simulación |

# |---|---|---|---|

# | 2 | Circuitos combinacionales | `funclog\_Nbits`, `SumArit\_Nbits`, `ALU\_Nbits` | \[EDA Playground](https://www.edaplayground.com/x/kLmp) |

# | 4 | Circuitos secuenciales | `reg\_nbits`, `ALU\_Reg\_Nbits` (+ testbench `TB\_ALUR`) | \[EDA Playground](https://www.edaplayground.com/x/BYNr) |

# 

# \## Taller 2 – Circuitos combinacionales

# 

# Todos los módulos trabajan con números de N bits en complemento a 2.

# 

# \- \*\*`funclog\_Nbits` (módulo lógico):\*\* realiza AND u OR entre `A` y `B`. La entrada `OP` elige la operación (`0` = AND, `1` = OR) y la salida `R` es el resultado de N bits.

# \- \*\*`SumArit\_Nbits` (módulo aritmético):\*\* suma o resta `A` y `B` según `OP` (`0` = suma, `1` = resta). Devuelve el resultado `R` y las flags `ZCVN` (Zero, Carry, Overflow, Negative).

# \- \*\*`ALU\_Nbits`:\*\* instancia el módulo aritmético y el lógico en un solo circuito. Con la entrada de selección de 2 bits elige entre cuatro operaciones y entrega el resultado y las flags `ZCVN` (solo para suma y resta).

# 

# | OP | Operación |

# |---|---|

# | `00` | Suma |

# | `01` | Resta |

# | `10` | AND |

# | `11` | OR |

# 

# \## Taller 4 – Circuitos secuenciales

# 

# \- \*\*`reg\_nbits`:\*\* registro de salida restringida de N bits.

# \- \*\*`ALU\_Reg\_Nbits`:\*\* la ALU del taller anterior con registros de N bits en las entradas y control de salida. Se opera con las señales `NroA`, `NroB`, `OP`, `W` (habilitación de los registros de entrada) y `EN\_OUT` (habilitación de la salida).

# \- \*\*`TB\_ALUR`:\*\* testbench para simular la ALU con registros.

# 

# \*\*Ejemplo de secuencia de activación (4 bits):\*\*

# 

# 1\. Se ingresa 7 en `NroA` (`0111`).

# 2\. Se ingresa −1 en `NroB` (`1111`).

# 3\. Se selecciona la suma (`OP = 00`).

# 4\. Se habilitan los registros de ambos números (`W = 11`).

# 5\. Se habilita la salida (`EN\_OUT = 1`).

# 

# \## Cómo probarlo

# 

# 1\. Abrir el link de EDA Playground del taller que se quiere ver.

# 2\. Elegir un simulador VHDL (por ejemplo GHDL) y ejecutar.

# 3\. Para ver las formas de onda, activar la opción de abrir EPWave después de la ejecución.

# 

# También se puede simular localmente con cualquier herramienta compatible con VHDL, como GHDL.

# 

# \## Estructura sugerida del repositorio

# 

# ```

# taller2-combinacionales/

# &#x20; funclog\_Nbits.vhd

# &#x20; SumArit\_Nbits.vhd

# &#x20; ALU\_Nbits.vhd

# taller4-secuenciales/

# &#x20; reg\_nbits.vhd

# &#x20; ALU\_Reg\_Nbits.vhd

# &#x20; TB\_ALUR.vhd

# README.md

# ```

# 

# \## Herramientas

# 

# \- VHDL

# \- EDA Playground (simulación en el navegador)

