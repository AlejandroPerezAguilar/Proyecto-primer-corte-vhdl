library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity menosde35s is 
    port(
        clk             : in  std_logic; -- Reloj principal
        reset           : in  std_logic; -- Reset activo en bajo
        start           : in  std_logic; -- Botón para iniciar
        stop            : in  std_logic; -- Botón para pausar
        ledfelicitacion : out std_logic; -- LED de felicitación
        seg_uni         : out std_logic_vector(6 downto 0); -- Display de unidades
        seg_dec         : out std_logic_vector(6 downto 0); -- Display de decenas
        limite35        : out std_logic -- Señal que indica llegada a 35 s
    );
end entity menosde35s;

architecture ss of menosde35s is --Inicio de la arquitectura de la entidad menosde35s

    -- Componente del divisor

    component divisorfreq is
        port(
            clk      : in  std_logic; -- Reloj de la FPGA
            freq_sel : in  std_logic_vector(1 downto 0); -- Selector de frecuencia
            clk_out  : out std_logic -- Reloj de salida dividido
        );
    end component; -- Finalización del componente divisorfreq

    -- Componente conversor BCD a 7 segmentos

    component bcd7 is
        port(
            A : in  std_logic_vector(3 downto 0); -- Entrada BCD
            d : out std_logic_vector(6 downto 0) -- Salida para el display
        );
    end component; -- Finalización del componente bcd7

    -- Señales internas 

    signal clck        : std_logic; -- Reloj lento
    signal total_seg   : integer range 0 to 35 := 0; -- Tiempo contado en segundos
    signal contar      : std_logic := '0'; -- Habilita el conteo

    signal start_ant   : std_logic := '1'; -- Valor anterior de start
    signal stop_ant    : std_logic := '1'; -- Valor anterior de stop
    signal clck_ant    : std_logic := '0'; -- Valor anterior del reloj lento

    signal pulso_start : std_logic := '0'; -- Pulso de inicio
    signal pulso_stop  : std_logic := '0'; -- Pulso de parada
    signal tick_1hz    : std_logic := '0'; -- Pulso del reloj de 1 Hz

begin

    -- Instancia del divisor

    u_clk: divisorfreq
        port map(
            clk      => clk,
            freq_sel => "00", -- El selector elige la frecuencia de 1 Hz
            clk_out  => clck -- La salida del divisor se guarda en clck
        );

    -- Instancia del display de unidades	

    u_uni: bcd7
        port map(
            A => std_logic_vector(to_unsigned(total_seg mod 10, 4)), -- "total_seg mod 10" obtiene la cifra de unidades
            d => seg_uni
        );	

    -- Instancia del display de decenas 

    u_dec: bcd7
        port map(
            A => std_logic_vector(to_unsigned(total_seg / 10, 4)), -- "total_seg / 10" obtiene la parte de las decenas
            d => seg_dec
        );

    -- Generación de pulsos 

    pulso_start <= '1' when (start_ant = '1' and start = '0') else '0'; -- Pulso_start vale 1 cuando antes start estaba en 1 y ahora está en 0
    pulso_stop  <= '1' when (stop_ant  = '1' and stop  = '0') else '0'; -- Pulso_stop vale 1 cuando antes stop estaba en 1 y ahora está en 0
    tick_1hz    <= '1' when (clck_ant  = '0' and clck  = '1') else '0'; -- Detecta un flanco de subida del reloj lento

    -- Registro de valores anteriores

    process(clk, reset)
    begin
        if reset = '0' then -- Si reset está en 0
            start_ant <= '1';
            stop_ant  <= '1';
            clck_ant  <= '0';
        elsif rising_edge(clk) then -- Guarda los estados anteriores
            start_ant <= start;
            stop_ant  <= stop;
            clck_ant  <= clck;
        end if;
    end process; --Finalización del process
 
    -- Proceso del conteo hasta 35 segundos
 
    process(clk, reset)
    begin
        if reset = '0' then -- Reinicio general del bloque
            total_seg        <= 0; -- "total_seg" vuelve a 0
            contar           <= '0'; -- "contar" se desactiva
            ledfelicitacion  <= '0'; -- "ledfelicitacion" se apaga
            limite35         <= '0'; -- "limite35" se apaga

        elsif rising_edge(clk) then
	
            -- Control de inicio
	
            if pulso_start = '1' then
                contar           <= '1'; -- Se habilita el conteo
                total_seg        <= 0; -- "total_seg" vuelve a empezar desde 0
                limite35         <= '0'; -- Se limpia la señal del límite
                ledfelicitacion  <= '0'; -- Se apaga el LED
            end if;

            -- Detener el conteo
	 
            if pulso_stop = '1' and contar = '1' then
                contar <= '0'; -- Se detiene el contador
	
                if total_seg >= 0 and total_seg <= 34 then
                    ledfelicitacion <= '1'; -- Enciende el LED de felicitación
                end if;
            end if;
			
            -- Avance del contador cada segundo 

            if tick_1hz = '1' and contar = '1' then
                if total_seg < 34 then
                    total_seg <= total_seg + 1; -- Incrementa un segundo
                elsif total_seg = 34 then
                    total_seg <= 35;
                    contar <= '0'; -- Se detiene al llegar al límite
                    limite35 <= '1'; -- Marca que alcanzó los 35 segundos
                end if;
            end if;

        end if;
    end process; --Finalización del process

end architecture ss; --Finalización de la arquitectura