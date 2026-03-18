library IEEE; 
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL; 

entity contador is
port( 	clk_in      : in  std_logic; --Reloj de la fpga
        sel_freq  : in  std_logic_vector(1 downto 0); --Selector de frecuencia de salida
        clk_out   : out std_logic --Reloj de salida dividido
    );
end entity;

architecture si of contador is

signal contador_i : integer := 0; --Contador que registra los ciclos del reloj principal
signal divisor  : integer	:=25000000;  --Valor máximo que determina la división de frecuencia
signal clk_aux   : std_logic := '0'; --Señal auxiliar que genera el reloj dividido

begin --Inicio de la arquitectura

--Selección del divisor segun sel_freq
--Dependiendo del valor de sel_freq se cambia la frecuencia de salida

divisor <= 25000000 when sel_freq = "00" else --Divide el reloj para obtener la frecuencia más baja (1 Hz)
           12500000 when sel_freq = "01" else --Frecuencia un poco mayor (2 Hz)
           6250000 when sel_freq = "10" else --Frecuencia aún mayor (4 Hz)
           3125000; --Frecuencia más alta disponible (8 Hz

--Proceso del divisor de frecuencia 

 process(clk_in) --El proceso se ejecuta en cada flanco del reloj principal
    begin
        if rising_edge(clk_in) then --En cada flanco ascendente del reloj

            --Comparacion del contador con el divisor

            if contador_i >= divisor then -- Si el contador alcanza el valor máximo
                contador_i <= 0; -- El contador se reinicia
                clk_aux <= not clk_aux; -- Se invierte la señal para generar el nuevo reloj
            else
                contador_i <= contador_i + 1; -- Si no ha llegado al límite, continúa contando
            end if;
        end if;
    end process;

    --Asignacion de la salida del reloj dividido

    clk_out <= clk_aux; --La salida del módulo es la señal de reloj dividida

end architecture si; 