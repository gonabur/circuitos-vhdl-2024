--------------------------------------
--TALLER 2 - ELECTRÓNICA DIGITAL------
--			GRUPO 14			------
-- diseño de ALU_Nbits			------
--------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU_Nbits is
	generic(N: integer:= 4);
    port(
    	nro1, nro2:in signed(N-1 downto 0);
        selec:in std_logic_vector(1 downto 0);
        resul: out signed(N-1 downto 0);
        zcvn: out std_logic_vector(3 downto 0);
    );
end ALU_Nbits;

architecture struct_arch of ALU_Nbits is
    signal A0, B0: signed(N-1 downto 0);
    signal OP0, OP1: std_logic;
    signal R0, R1: signed(N-1 downto 0);
    signal RX: signed(N-1 downto 0);

begin
--ASIGNAR SEÑALES
	A0 <= nro1;
    B0 <= nro2;
    RX <= (others => 'X');

--INSTANCIA Bloque lógico
    funclog_Nbits: entity work.funclog_Nbits
    generic map(N => N)
    port map(
    	A => A0,
        B => B0,
        OP => OP0,
        R => R0
    );
    
--INSTANCIA Bloque Aritmético
	SumArit_Nbits: entity work.SumArit_Nbits
    generic map(N => N)
    port map(
    	A => A0,
        B => B0,
        OP => OP1,
        R => R1,
        ZCVN => zcvn
    );
    
	--Seleccion y uso de los bloques
	with selec select
        OP0 <= '0' when "10", -- AND
               '1' when "11", -- OR
               'X' when others;

    with selec select
        OP1 <= '0' when "00", -- Suma
               '1' when "01", -- Resta
               'X' when others;

    with selec select
        resul <= R0 when "10", -- AND
                 R0 when "11", -- OR
                 R1 when "00", -- Suma
                 R1 when "01", -- Resta
                 RX when others;

end struct_arch;
