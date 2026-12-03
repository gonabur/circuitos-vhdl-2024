-- Code your testbench here
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

ENTITY test_ALU_Reg_Nbits is
END test_ALU_Reg_Nbits;

architecture Behavioral of test_ALU_Reg_Nbits is

	constant M: integer := 4;
    constant B: integer := 3;
    constant T: time := 10 ns;
    
    component Alu_Reg_Nbits
    generic(N: integer := 4);
    port(
    	NroA, NroB: in std_logic_vector(N-1 downto 0);
        OP, W: in std_logic_vector(1 downto 0);
        CLK: in std_logic;
        EN_OUT: in std_logic;
        FLAGS: out std_logic_vector (B downto 0);
        NroC: out std_logic_vector (N-1 downto 0);
        );
	end component;
    
--entradas
signal NroA_test, NroB_test : std_logic_vector(M-1 downto 0);
signal OP_Test, W_Test : std_logic_vector(1 downto 0);
signal CLK_Test, EN_OUT_Test : std_logic;

--salidas
signal FLAGS_Test : std_logic_vector(B downto 0);
signal NroC_Test : std_logic_vector(M-1 downto 0);

begin

	uut: ALU_Reg_Nbits
    generic map(N => M)
    port map(
    	NroA => NroA_test,
        NroB => NroB_test,
        NroC => NroC_test,
        OP => OP_Test,
        W => W_Test,
        CLK => CLK_Test,
        EN_OUT => EN_OUT_Test,
        FLAGS => FLAGS_Test
	);
    process 
    begin
    	clk_test <= '0';
        wait for T/2;
        clk_test <= '1';
        wait for T/2;
    end process;
    
    process
    begin
    
-- caso de prueba 7 + (-1) 
    NroA_test <= "0111"; -- se asigna al numero A "7"
    NroB_test <= "1111"; -- se asigna al numero B "-1"
    OP_Test <= "00"; -- se selecciona la operación de suma
    W_Test <= "11"; -- se habilitn el registro en ambos flip-flop
    EN_OUT_Test <= '1'; --se habilita la salida
    wait for 20 ns;
    assert NroC_Test = "0110" report "Fallo resultado" severity failure;
    assert FLAGS_Test(3) = '0' report "Fallo flag Z" severity failure;
    assert FLAGS_Test(2) = '1' report "Fallo flag C" severity failure;
    assert FLAGS_Test(1) = '0' report "Fallo flag V" severity failure;
	assert FLAGS_Test(0) = '0' report "Fallo flag n" severity failure;
    
    --Fin de simulacion
    assert false report "simulacion terminada" severity note;
    wait;
    end process;
end Behavioral;