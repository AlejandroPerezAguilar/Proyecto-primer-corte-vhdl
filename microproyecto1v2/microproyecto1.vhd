library IEEE; 
use IEEE.STD_LOGIC_1164.ALL;

entity microproyecto1 is
    port(
        clk              : in  std_logic; -- Reloj principal del sistema
        reset            : in  std_logic; -- Reset general activo en bajo
        start            : in  std_logic; -- Botón para iniciar el conteo
        stop             : in  std_logic; -- Botón para detener el conteo
        led_alarma       : out std_logic; -- LED que indica exceso de tiempo
        ledfelicitacion  : out std_logic; -- LED que indica salida antes de 35 s
        seguni_exceso    : out std_logic_vector(6 downto 0); -- Display unidades del exceso
        segdec_exceso    : out std_logic_vector(6 downto 0); -- Display decenas del exceso
        seguni_menos35   : out std_logic_vector(6 downto 0); -- Display unidades antes de 35 s
        segdec_menos35   : out std_logic_vector(6 downto 0)  -- Display decenas antes de 35 s
    );
end entity microproyecto1;



architecture ss of microproyecto1 is --Inicio de la arquitectura de la entidad proyecto1

    -- Componente del conteo hasta 35 segundos

    component menosde35s is
        port(
            clk             : in  std_logic; -- Reloj principal
            reset           : in  std_logic; -- Reset activo en bajo
            start           : in  std_logic; -- Botón de inicio
            stop            : in  std_logic; -- Botón de parada
            ledfelicitacion : out std_logic; -- LED de felicitación
            seg_uni         : out std_logic_vector(6 downto 0); -- Display de unidades
            seg_dec         : out std_logic_vector(6 downto 0); -- Display de decenas
            limite35        : out std_logic -- Señal que indica llegada a 35 s
        );
    end component; -- Finaliza el componente "menosde35s"

    -- Componente del tiempo de exceso

    component tiempo_exceso is
        port(
            clk         : in  std_logic; -- Reloj principal
            rst_n       : in  std_logic; -- Reset activo en bajo
            inicio_35s  : in  std_logic; -- Señal que inicia el conteo extra
            stop_n      : in  std_logic; -- Botón para detener el exceso
            led_alerta  : out std_logic; -- LED de alarma
            seg_uni_out : out std_logic_vector(6 downto 0); -- Display de unidades del exceso
            seg_dec_out : out std_logic_vector(6 downto 0)  -- Display de decenas del exceso
        );
    end component; -- Finaliza el componente "tiempo_exceso"

    -- SEÑALES INTERNAS

    signal led_alarma_int      : std_logic; -- Conexión interna del LED de alarma
    signal led_felic_int       : std_logic; -- Conexión interna del LED de felicitación
    signal seg_uni_35_int      : std_logic_vector(6 downto 0); -- Unidades del conteo hasta 35
    signal seg_dec_35_int      : std_logic_vector(6 downto 0); -- Decenas del conteo hasta 35
    signal seg_uni_exc_int     : std_logic_vector(6 downto 0); -- Unidades del tiempo extra
    signal seg_dec_exc_int     : std_logic_vector(6 downto 0); -- Decenas del tiempo extra
    signal limite35_int        : std_logic; -- Señal que se activa al llegar a 35 segundos

begin

    -- INSTANCIA DEL BLOQUE QUE CUENTA HASTA 35 SEGUNDOS

    bloque_menos35: menosde35s
        port map(
            clk             => clk, -- El reloj principal entra al bloque menosde35s
            reset           => reset, -- Reset general del sistema
            start           => start, -- Señal para iniciar el conteo
            stop            => stop, -- Señal para detener el conteo
            ledfelicitacion => led_felic_int, -- Guarda internamente la salida del LED de felicitación
            seg_uni         => seg_uni_35_int, -- Guarda internamente las unidades del conteo principal
            seg_dec         => seg_dec_35_int, -- Guarda internamente las decenas del conteo principal
            limite35        => limite35_int -- Señal que indica que se llegó a 35 s
        );

    -- INSTANCIA DEL BLOQUE QUE CUENTA EL EXCESO

    bloque_exceso: tiempo_exceso
        port map(
            clk         => clk, -- El reloj principal entra al bloque de exceso
            rst_n       => reset, -- Reset general del sistema
            inicio_35s  => limite35_int, -- Inicia el conteo extra cuando se alcanzan los 35 s
            stop_n      => stop, -- Detiene el exceso cuando se presiona stop
            led_alerta  => led_alarma_int, -- Guarda internamente la salida del LED de alarma
            seg_uni_out => seg_uni_exc_int, -- Guarda internamente las unidades del tiempo extra
            seg_dec_out => seg_dec_exc_int -- Guarda internamente las decenas del tiempo extra
        );

    -- ASIGNACIÓN DE LOS LEDS

    led_alarma      <= led_alarma_int; -- El LED de alarma depende del bloque de exceso
    ledfelicitacion <= led_felic_int; -- El LED de felicitación depende del bloque de menos de 35 s

    -- CONTROL DE LOS DISPLAYS
    -- Antes de 35 segundos solo se muestran los displays del primer contador.
    -- Después de 35 segundos se mantienen los displays del primer bloque y se activan los de exceso.

    process(limite35_int, seg_uni_35_int, seg_dec_35_int, seg_uni_exc_int, seg_dec_exc_int)
    begin

        case limite35_int is

            when '0' =>
                seguni_menos35 <= seg_uni_35_int; -- Muestra unidades del conteo principal
                segdec_menos35 <= seg_dec_35_int; -- Muestra decenas del conteo principal
                seguni_exceso  <= "1111111"; -- Display apagado
                segdec_exceso  <= "1111111"; -- Display apagado

            when others =>
                seguni_menos35 <= seg_uni_35_int; -- Mantiene el valor del conteo principal
                segdec_menos35 <= seg_dec_35_int; -- Mantiene el valor del conteo principal
                seguni_exceso  <= seg_uni_exc_int; -- Muestra unidades del tiempo extra
                segdec_exceso  <= seg_dec_exc_int; -- Muestra decenas del tiempo extra

        end case;

    end process;

end architecture ss; --Finalización de la arquitectura
 
