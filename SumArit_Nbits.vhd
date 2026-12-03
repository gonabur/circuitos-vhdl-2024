--------------------------------------
--TALLER 2 - ELECTRÓNICA DIGITAL------
--			GRUPO 14			------
-- diseño de SumArit_Nbits		------
--------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity SumArit_Nbits is
    generic(
        N: integer:= 4 --generico
    );
    port(
        A, B: in signed(N-1 downto 0);
        OP: in std_logic;
        ZCVN: out std_logic_vector(3 downto 0);
        R: out signed(N-1 downto 0)
    );
end SumArit_Nbits;

architecture struct_arch of SumArit_Nbits is
	signal temp_resultado: signed (N downto 0);
    constant ZERO: signed(N-1 downto 0) := (others => '0'); -- inicializada en cero para comparar.
begin
			--Selección suma o resta
    with OP select
    R <= (A + B) when '0', (A - B) when '1', (others => 'X') when others;
    
    		--Flag cero
    ZCVN(3) <= '1' when R = ZERO else '0'; --Compara si R = "0000..."
    
    		--Flag carry
    with OP select
    temp_resultado <= ('0' & A) + ('0' & B) when '0', --Se concatena 1 cero mas
    				  ('0' & A) - ('0' & B) when others;
	--Comparacion MSB
    ZCVN(2) <= '1' when temp_resultado(N) = '1' else '0';
    
    
    		--Flag overflow
	ZCVN(1) <= '1' when (A(N-1) = '0' and B(N-1) = '0' and R(N-1) = '1')
    				or (A(N-1) = '1' and B(N-1) = '1' and R(N-1) = '0') 
               else '0';
            --Flag negative
	ZCVN(0) <= '1' when R(N-1) = '1' else '0';
    
end struct_arch;