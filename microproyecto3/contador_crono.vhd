library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity contador_crono is
    port(
        clk_pulso : in  std_logic;                    -- Pulso que hace avanzar el cronómetro
        rst_n     : in  std_logic;                    -- Reset activo en bajo
        seg_u     : out std_logic_vector(3 downto 0); -- Salida en BCD para unidades de segundo
        seg_d     : out std_logic_vector(3 downto 0); -- Salida en BCD para decenas de segundo
        minutos   : out std_logic_vector(3 downto 0)  -- Salida en BCD para los minutos
    );
end entity contador_crono;

architecture pp of contador_crono is

    -- Registro para unidades de segundo, cuenta de 0 a 9
    signal u_reg : integer range 0 to 9 := 0;

    -- Registro para decenas de segundo, cuenta de 0 a 5
    signal d_reg : integer range 0 to 5 := 0;

    -- Registro para minutos, en este caso cuenta de 0 a 9
    signal m_reg : integer range 0 to 9 := 0;

begin

    -- Este proceso controla todo el conteo del cronómetro
    process(clk_pulso, rst_n)
    begin
        -- Si el reset se activa, todo vuelve a cero
        if rst_n = '0' then
            u_reg <= 0;
            d_reg <= 0;
            m_reg <= 0;

        -- si llega un flanco de subida del pulso, avanza el conteo
        elsif rising_edge(clk_pulso) then

            -- primero se revisan las unidades
            if u_reg = 9 then
                u_reg <= 0;

                -- Si las unidades llegaron a 9, se incrementan las decenas
                if d_reg = 5 then
                    d_reg <= 0;

                    -- Si también las decenas llegaron a 5, entonces avanza el minuto
                    if m_reg = 9 then
                        m_reg <= 0;
                    else
                        m_reg <= m_reg + 1;
                    end if;

                else
                    d_reg <= d_reg + 1;
                end if;

            else
                u_reg <= u_reg + 1;
            end if;
        end if;
    end process;

    -- Aqui se convierten los enteros a BCD de 4 bits
    seg_u   <= std_logic_vector(to_unsigned(u_reg, 4));
    seg_d   <= std_logic_vector(to_unsigned(d_reg, 4));
    minutos <= std_logic_vector(to_unsigned(m_reg, 4));

end architecture pp;