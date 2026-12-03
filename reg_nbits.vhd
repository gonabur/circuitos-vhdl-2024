library IEEE;
use IEEE.std_logic_1164.ALL;
use IEEE.numeric_std.ALL;

entity reg_Nbits is
    generic(N: integer := 4);
    port(
        -- Entradas
        D: in std_logic_vector(N-1 downto 0);
        clk: in std_logic;
        -- Señales de control
        w_i, en_out_i: in std_logic;
        -- Salidas
        Q: out std_logic_vector(N-1 downto 0)
    );
end reg_Nbits;

architecture struct_arch of reg_Nbits is
    -- Almacenamiento temporal para los datos
    signal q_signal: std_logic_vector(N-1 downto 0);

begin

    -- Proceso de escritura
    process(clk)
    begin
        if rising_edge(clk) then
            if w_i = '1' then
                q_signal <= D;  -- Escribir dato en señal temporal
            end if;
        end if;
    end process;

    -- Proceso de salida
    process(clk)
    begin
        if rising_edge(clk) then
            if (en_out_i = '1') then
                Q <= q_signal;  -- Salida de datos si está habilitada
            else
                Q <= (others => 'Z');  -- Estado de alta impedancia
            end if;
        end if;
    end process;

end struct_arch;