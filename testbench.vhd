
library IEEE;
use IEEE.std_logic_1164.ALL;
use IEEE.numeric_std.ALL;

entity reg_Nbits_test is
end reg_Nbits_test;

architecture struct_arch_test of reg_Nbits_test is
    constant N : integer := 4;  -- Tamaño del registro
    constant demora : time := 10 ns;  -- Tiempo de simulación

    -- Señales de prueba
    signal test_in_D : std_logic_vector(N-1 downto 0);
    signal test_in_clk, test_in_w_i, test_in_en_out_i : std_logic;
    signal test_out_Q : std_logic_vector(N-1 downto 0);

    -- Declaración del componente a probar
    component reg_Nbits
    generic ( n : integer := 4);
        port(
            D: in std_logic_vector(N-1 downto 0);
            clk: in std_logic;
            w_i, en_out_i: in std_logic;
            Q: out std_logic_vector(N-1 downto 0)
        );
    end component;

begin

    -- Instancia del registro a probar
    uut: reg_Nbits
        port map(
            D => test_in_D,
            clk => test_in_clk,
            w_i => test_in_w_i,
            en_out_i => test_in_en_out_i,
            Q => test_out_Q
        );

    -- Proceso de generación de reloj
    process
    begin
            test_in_clk <= '0';
            wait for demora / 2;
            test_in_clk <= '1';
            wait for demora / 2;
    end process;

    -- Proceso de estímulo
    process
    begin
        -- Caso de prueba 1: Escribir valor
        test_in_w_i <= '1';  -- Habilitar escritura        
        test_in_D <= "1010";
        test_in_en_out_i <= '1';  -- Habilitar salida
        wait for demora;

        -- caso de prueba 2: Verificar que Q coincide con el valor escrito
        wait for demora;
        assert (test_out_Q = "1010") report "Error Caso 2" severity failure;
        
        -- Caso de prueba 3: No cambiar cuando la escritura está deshabilitada
        test_in_D <= "1111";  -- Cambiar entrada pero w_i no esta habilitada
        test_in_w_i <= '0';
        wait for demora;
        assert (test_out_Q = "1010") report "Error Caso 3" severity failure;

        -- Caso de prueba 4: Habilitar salida
        test_in_en_out_i <= '1';
        wait for demora;
        assert (test_out_Q = "1010") report "Error Caso 4" severity failure;

        -- Caso de prueba 5: Deshabilitar salida
        test_in_en_out_i <= '0';
        wait for demora;
        assert (test_out_Q = "ZZZZ") report "Error Caso 5" severity failure;

        wait;  -- Finalizar la simulación
    end process;

end struct_arch_test;