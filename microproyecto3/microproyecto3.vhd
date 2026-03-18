library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity microproyecto3 is
    port(
        clk_pr   : in  std_logic;                     -- reloj principal
        boton    : in  std_logic;                     -- botón activo en bajo
        seg_uni  : out std_logic_vector(6 downto 0); -- unidades
        seg_dec  : out std_logic_vector(6 downto 0); -- decenas
        seg_min  : out std_logic_vector(7 downto 0)  -- minutos
    );
end entity microproyecto3;

architecture cc of microproyecto3 is

    component contador is
        port(
            clk_in : in  std_logic;
            sel_freq   : in  std_logic_vector(1 downto 0);
            clk_out : out std_logic
        );
    end component;

    component bcd7 is
        port(
            A  : in  std_logic_vector(3 downto 0);
            d	: out std_logic_vector(6 downto 0)
        );
    end component;

    component contador_crono is
        port(
            clk_pulso : in  std_logic;
            rst_n     : in  std_logic;
            seg_u     : out std_logic_vector(3 downto 0);
            seg_d     : out std_logic_vector(3 downto 0);
            minutos   : out std_logic_vector(3 downto 0)
        );
    end component;

       constant LIMITE_RESET : integer := 100_000_000; -- 2 segundos a 50 MHz

    signal clk_1hz       : std_logic;

    signal contando      : std_logic := '0';
    signal reset_n_cnt   : std_logic := '1';

    signal bcd_u         : std_logic_vector(3 downto 0);
    signal bcd_d         : std_logic_vector(3 downto 0);
    signal bcd_m         : std_logic_vector(3 downto 0);

    signal btn_reg0      : std_logic := '1';
    signal btn_reg1      : std_logic := '1';
    signal btn_old       : std_logic := '1';

    signal tiempo_press  : integer range 0 to 100_000_001 := 0;
    signal reset_largo   : std_logic := '0';

begin

    -- divisor para obtener 1 Hz
    bloque_reloj : contador
        port map(
            clk_in => clk_pr,
            sel_freq    => "00",
            clk_out  => clk_1hz
        );

    -- lógica del botón único
    process(clk_pr)
    begin
        if rising_edge(clk_pr) then

            -- sincronización simple del botón
            btn_reg0 <= boton;
            btn_reg1 <= btn_reg0;

            -- normalmente no se está reseteando el contador
            reset_n_cnt <= '1';

            if btn_reg1 = '0' then
                -- el botón sigue presionado
                if tiempo_press < LIMITE_RESET then
                    tiempo_press <= tiempo_press + 1;
                end if;

                -- si la pulsación ya fue larga, se hace reset
                if tiempo_press >= LIMITE_RESET and reset_largo = '0' then
                    reset_n_cnt <= '0';
                    contando    <= '0';
                    reset_largo <= '1';
                end if;

            else
                -- al soltar, si no hubo reset largo, se cambia start/stop
                if btn_old = '0' and reset_largo = '0' then
                    contando <= not contando;
                end if;

                -- se limpian auxiliares para la próxima pulsación
                tiempo_press <= 0;
                reset_largo  <= '0';
            end if;

            btn_old <= btn_reg1;
        end if;
    end process;

    -- contador principal
    bloque_conteo : contador_crono
        port map(
            clk_pulso => clk_1hz and contando,
            rst_n     => reset_n_cnt,
            seg_u     => bcd_u,
            seg_d     => bcd_d,
            minutos   => bcd_m
        );

    -- displays
    disp_unidades : bcd7
        port map(
            A  => bcd_u,
            d => seg_uni
        );

    disp_decenas : bcd7
        port map(
            A  => bcd_d,
            d => seg_dec
        );

    disp_minutos : bcd7
        port map(
            A  => bcd_m,
            d => seg_min(6 downto 0)
        );

    seg_min(7) <= '0';

end architecture cc;