library IEEE; 
use IEEE.STD_LOGIC_1164.ALL; 
use IEEE.NUMERIC_STD.ALL; 

entity tiempo_exceso is
    port(
        clk         : in  std_logic; -- Reloj principal del sistema
        rst_n       : in  std_logic; -- Reset activo en bajo
        inicio_35s  : in  std_logic; -- Señal de inicio del conteo extra
        stop_n      : in  std_logic; -- Botón para detener el exceso
        led_alerta  : out std_logic; -- LED de alarma
        seg_uni_out : out std_logic_vector(6 downto 0); -- Display de unidades
        seg_dec_out : out std_logic_vector(6 downto 0)  -- Display de decenas
    );
end entity tiempo_exceso;

architecture jj of tiempo_exceso is --Inicio de la arquitectura de la entidad tiempo_exceso

    -- Componente divisor de frecuencia

    component divisorfreq is
        port(
            clk      : in  std_logic;
            freq_sel : in  std_logic_vector(1 downto 0);
            clk_out  : out std_logic
        );
    end component; -- Finalización del componente divisorfreq

    -- Componente BCD a 7 segmentos

    component bcd7 is
        port(
            A : in  std_logic_vector(3 downto 0);
            d : out std_logic_vector(6 downto 0)
        );
    end component; -- Finalización del componente bcd7

    -- Señales internas

    signal clk_1hz      : std_logic; -- Señal de 1 Hz
    signal tiempo_extra : integer range 0 to 99 := 0; -- Segundos de exceso
    signal alarma_int   : std_logic := '0'; -- Señal interna de alarma
    signal contando     : std_logic := '0'; -- Habilita el conteo extra

    signal stop_ant     : std_logic := '1'; -- Valor anterior de stop
    signal inicio_ant   : std_logic := '0'; -- Valor anterior de inicio_35s
    signal clk1_ant     : std_logic := '0'; -- Valor anterior del reloj de 1 Hz

    signal pulso_stop   : std_logic := '0'; -- Pulso al detener
    signal pulso_inicio : std_logic := '0'; -- Pulso al iniciar exceso

begin

    -- Instancia del divisor

    u_clk: divisorfreq
        port map(
            clk      => clk,
            freq_sel => "00", -- El selector elige la frecuencia de 1 Hz
            clk_out  => clk_1hz -- La salida del divisor se guarda en clk_1hz
        );

    -- Instancia del display de unidades

    u_uni: bcd7
        port map(
            A => std_logic_vector(to_unsigned(tiempo_extra mod 10, 4)), -- "tiempo_extra mod 10" obtiene la cifra de unidades
            d => seg_uni_out
        );

    -- Instancia del display de decenas

    u_dec: bcd7
        port map(
            A => std_logic_vector(to_unsigned(tiempo_extra / 10, 4)), -- "tiempo_extra / 10" obtiene la parte de las decenas
            d => seg_dec_out
        );

    -- Detección de flancos

    process(clk)
    begin
        if rising_edge(clk) then
            stop_ant    <= stop_n;
            inicio_ant  <= inicio_35s;
            pulso_stop   <= '0';
            pulso_inicio <= '0';

            if stop_ant = '1' and stop_n = '0' then
                pulso_stop <= '1';
            end if;

            if inicio_ant = '0' and inicio_35s = '1' then
                pulso_inicio <= '1';
            end if;
        end if;
    end process; --Finalización del process

    -- "pulso_stop" vale 1 cuando antes stop_n estaba en 1 y ahora está en 0
    -- "pulso_inicio" vale 1 cuando antes inicio_35s estaba en 0 y ahora está en 1

    -- Registro del reloj de 1 Hz

    process(clk, rst_n)
    begin
        if rst_n = '0' then
            clk1_ant <= '0';
        elsif rising_edge(clk) then
            clk1_ant <= clk_1hz;
        end if;
    end process; --Finalización del process

    -- Proceso del conteo extra

    process(clk, rst_n)
    begin
        if rst_n = '0' then -- Si rst_n está en 0
            tiempo_extra <= 0; -- "tiempo_extra" vuelve a 0
            alarma_int   <= '0'; -- Se apaga la alarma
            contando     <= '0'; -- Se desactiva el conteo

        elsif rising_edge(clk) then

            -- Inicio del conteo extra

            if pulso_inicio = '1' then
                contando     <= '1'; -- Se activa el conteo extra
                tiempo_extra <= 0; -- El tiempo extra empieza desde 0
                alarma_int   <= '1'; -- Se enciende la alarma
            end if;

            -- Detención del conteo extra

            if pulso_stop = '1' and contando = '1' then
                contando   <= '0'; -- Si se detecta stop y estaba contando, se detiene
                alarma_int <= '0'; -- Se apaga la alarma
            end if;

            -- Avance del contador cada segundo

            if clk1_ant = '0' and clk_1hz = '1' and contando = '1' then
                tiempo_extra <= tiempo_extra + 1; -- Sigue aumentando el tiempo de exceso
            end if;

        end if;
    end process; --Finalización del process

    led_alerta <= alarma_int; -- La salida del LED toma el valor de la señal interna

end architecture jj; --Finalización de la arquitectura