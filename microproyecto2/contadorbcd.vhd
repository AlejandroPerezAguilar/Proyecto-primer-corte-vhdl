library IEEE; 
use IEEE.STD_LOGIC_1164.ALL; 
use IEEE.NUMERIC_STD.ALL; 

entity contadorbcd is 
    port(
        clck  : in  std_logic; 		-- Reloj de entrada que controla el conteo
        rst      : in  std_logic; 	-- Señal de reinicio del contador
        seg_u    : out std_logic_vector(3 downto 0); 	-- Salida BCD para unidades de segundo
        seg_d    : out std_logic_vector(3 downto 0); 	-- Salida BCD para decenas de segundo
        minuto   : out std_logic_vector(3 downto 0)  	-- Salida BCD para minutos
    );
end entity;	

architecture no of contadorbcd is

		-- Señales internas (Variables donde se almacena el conteo)

signal unidades_seg : integer range 0 to 9 := 0; --	Guarda las unidades de segundo (0-9)
signal decenas_seg  : integer range 0 to 5 := 0; --	Guarda las decenas de segundo (0-5)
signal minutos_cnt  : integer range 0 to 9 := 0; --	Guarda los minutos (0-9)

begin 

process(clck, rst) --Proceso principal del contador
begin

    --Reinicio 

    if rst = '0' then --Si el reset está activo

        unidades_seg <= 0; --Se reinician las unidades de segundo
        decenas_seg  <= 0; --Se reinician las decenas de segundo
        minutos_cnt  <= 0; --Se reinician los minutos

    --Conteo del temporizador 

    elsif rising_edge(clck) then --En cada flanco ascendente del reloj

        --Contador de las unidades de segundo

        if unidades_seg < 9 then --Si aún no llega al máximo
            unidades_seg <= unidades_seg + 1; --Incrementa las unidades
        else
            unidades_seg <= 0; --Si llega a 9, vuelve a 0

            --Contador de las decenas de segundo

            if decenas_seg < 5 then --Si aún no llega a 5
                decenas_seg <= decenas_seg + 1; --Incrementa las decenas
            else
                decenas_seg <= 0; --Si llega a 5, vuelve a 0

                --Minutos

                if minutos_cnt < 9 then --Si aún no llega a 9
                    minutos_cnt <= minutos_cnt + 1; --Incrementa los minutos
                else
                    minutos_cnt <= 0; --Si llega a 9, vuelve a 0
                end if;

            end if;

        end if;

    end if;

end process; 

--Conversion a BCD para los displays

seg_u  <= std_logic_vector(to_unsigned(unidades_seg, 4)); --Convierte unidades de segundo a BCD
seg_d  <= std_logic_vector(to_unsigned(decenas_seg, 4)); --Convierte decenas de segundo a BCD
minuto <= std_logic_vector(to_unsigned(minutos_cnt, 4)); --Convierte minutos a BCD

end architecture no; 