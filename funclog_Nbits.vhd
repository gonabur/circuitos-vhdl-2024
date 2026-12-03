--------------------------------------
--TALLER 2 - ELECTRÓNICA DIGITAL------
--			GRUPO 14			------
-- diseño de funclog_Nbits		------
--------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity funclog_Nbits is
    generic(
        N: integer := 4 -- nBits - generic
    );
    port(
        A, B: in signed(N-1 downto 0); 
        OP: in std_logic; 
        R: out signed(N-1 downto 0)     
    );
end funclog_Nbits;

architecture struct_arch of funclog_Nbits is
begin
	with OP select
        R <= A and B when '0', (A or B) when '1', (others => 'X') when others;
end struct_arch;
