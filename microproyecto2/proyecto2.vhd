library IEEE; 
use IEEE.STD_LOGIC_1164.ALL; 
use IEEE.NUMERIC_STD.ALL; 


entity proyecto2 is 
    port(
        clk_in      : in  std_logic;--Reloj principal del sistema
        start_btn    : in  std_logic;--Botón para iniciar el conteo
        stop_btn    : in  std_logic;--Botón para detener el conteo
        reset_btn   : in  std_logic;--Botón para reiniciar el contador
        disp_uni    : out std_logic_vector(6 downto 0);--Salida para display de unidades
        disp_dec    : out std_logic_vector(6 downto 0);--Salida para display de decenas
        disp_min    : out std_logic_vector(7 downto 0) --Salida para display de minutos
    );
end entity proyecto2;

architecture nn of proyecto2 is

    --Declaracion de componentes
    --Se definen los módulos internos que forman parte del sistema

    component divfreq is --Divisor de frecuencia
        port(
            clk_in     : in  std_logic; --Reloj de entrada
            sel_freq   : in  std_logic_vector(1 downto 0); --Selector de frecuencia
            clk_out : out std_logic --Reloj dividido de salida
        );
    end component;

    component bcd7 is --Decodificador de BCD a 7 segmentos
        port(
            A : in  std_logic_vector(3 downto 0); --Entrada en código BCD
            d : out std_logic_vector(6 downto 0)  --Salida hacia el display
        );
    end component;

    component contadorbcd is --Contador que entrega unidades, decenas y minutos en BCD
        port(
            clck : in  std_logic; --Señal de reloj para el contador
            rst     : in  std_logic; --Señal de reinicio
            seg_u   : out std_logic_vector(3 downto 0); --BCD de unidades de segundo
            seg_d   : out std_logic_vector(3 downto 0); --BCD de decenas de segundo
            minuto  : out std_logic_vector(3 downto 0)  --BCD de minutos
        );
    end component;

    --Señales internas (Conectan los bloques del sistema)

    signal reloj_lento  : std_logic; --Señal de reloj dividida
    signal run_count    : std_logic := '0'; --Habilita o bloquea el conteo
    signal bcd_uni      : std_logic_vector(3 downto 0); --BCD de unidades
    signal bcd_dec      : std_logic_vector(3 downto 0); --BCD de decenas
    signal bcd_min      : std_logic_vector(3 downto 0); --BCD de minutos

begin

    --Divisorr de frecuencia 
    --Genera un reloj lento a partir del reloj principal

    gen_clk: divfreq
        port map(
            clk_in     => clk_in, --Conexión con el reloj principal
            sel_freq   => "00", --Selección de la frecuencia más baja
            clk_out => reloj_lento --Salida del reloj dividido
        );

    --Proceso de control del contador 
    --Este proceso decide cuándo el conteo se activa o se detiene

    process(clk_in)
    begin
        if rising_edge(clk_in) then --Se evalúa en cada flanco ascendente del reloj principal

            if reset_btn = '0' then --Si se presiona reset
                run_count <= '0'; --Se deshabilita el conteo

            elsif stop_btn = '0' then --Si se presiona stop
                run_count <= '0'; --Se detiene el contador

            elsif start_btn = '0' then --Si se presiona start
                run_count <= '1'; --Se habilita el contador

            end if;
        end if;
    end process;

    --Instancia del contador principal 
    --Solo cuenta cuando run_count está activo

    bloque_contador: contadorbcd
        port map(
            clck => reloj_lento and run_count, --El contador funciona solo si está habilitado
            rst     => reset_btn, --Señal de reinicio del contador
            seg_u   => bcd_uni, --Salida BCD de unidades
            seg_d   => bcd_dec, --Salida BCD de decenas
            minuto  => bcd_min --Salida BCD de minutos
        );

    --Decodificadores para los displays
    --Transforman cada valor BCD a código para 7 segmentos

    display_u: bcd7 port map(A => bcd_uni, d => disp_uni); --Display de unidades
    display_d: bcd7 port map(A => bcd_dec, d => disp_dec); --Display de decenas
    display_m: bcd7 port map(A => bcd_min, d => disp_min(6 downto 0)); --Display de minutos

    --Control del punto decimal del display de minutos 

    disp_min(7) <= '0'; --Se mantiene apagado el punto decimal

end architecture nn;