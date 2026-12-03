library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU_Reg_Nbits is
	generic(
    	N: integer:= 4;
        B: integer:= 3;
    );
    port(
    --Entradas
    		--N-bits
    	NroA, NroB: in std_logic_vector(N-1 downto 0);
        	--2 bits
        OP, W: in std_logic_vector(1 downto 0); --W(0): modificar A, W(1): modificar B
        	--1 bit
        CLK: in std_logic;
        EN_OUT: in std_logic;
	--Salidas
    		--4 bits
    	FLAGS, NroC: out std_logic_vector (B downto 0);
    );
end ALU_Reg_Nbits;

architecture struct_arch of ALU_Reg_Nbits is
	signal A_t, B_t: std_logic_vector(N-1 downto 0);
    signal C_t: std_logic_vector(B downto 0);
    signal w_A, w_B: std_logic;

begin
    --Señales para los registros
    A_t <= NroA; 
    B_t <= NroB;
    C_t <= NroC;
    --Writes para registros (para evitar cast)
    w_A <= w(0);
    w_B <= w(1);
    
	--Instancia reg_nbits: A
    Reg_Nbits_A: entity work.reg_nbits(struct_arch)--
    generic map(N => N)
    port map(
    	D => A_t, 
        clk => clk,
        w_i => w_A,
        en_out_i => EN_OUT
    );
	--Instancia reg_nbits: B
    Reg_Nbits_B: entity work.reg_nbits(struct_arch)--
    generic map(N => N)
    port map(
    	D => B_t,
        clk => clk,
        w_i => w_B,
        en_out_i => EN_OUT
    );
    
	--Instancia reg_nbits: C
    Reg_Nbits_C: entity work.reg_nbits(struct_arch)--
    generic map(N => N)
    port map(
    	D => C_t, 
        clk => clk,
        w_i => '1', --revisar
        en_out_i => EN_OUT
    );
	--Instancia ALU N-bits
	ALU_Nbits: entity work.ALU_Nbits(struct_arch)--
    generic map(N => N)
    port map(
    	nro1 => signed(NroA),
        nro2 => signed(NroB),
        selec => OP,
        zcvn => FLAGS,
        std_logic_vector(resul) => NroC
    );

end struct_arch;