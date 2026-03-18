library IEEE; 
use IEEE.STD_LOGIC_1164.ALL; 

entity bcd7 is 
    port (
A: in  std_logic_vector(3 downto 0); -- Entrada BCD de 4 bits
d: out std_logic_vector(6 downto 0)  -- Salida hacia el display de 7 segmentos
    );
end entity bcd7;

architecture tt of bcd7 is --Inicio de la arquitectura de la entidad bcd7
begin

process(A)

begin

case A is

when "0000" => D <= "1000000"; -- 0
when "0001" => D <= "1111001"; -- 1
when "0010" => D <= "0100100"; -- 2
when "0011" => D <= "0110000"; -- 3
when "0100" => D <= "0011001"; -- 4
when "0101" => D <= "0010010"; -- 5
when "0110" => D <= "0000010"; -- 6
when "0111" => D <= "1111000"; -- 7
when "1000" => D <= "0000000"; -- 8
when "1001" => D <= "0010000"; -- 9
when others => D <= "1111111"; -- Se apagan
		
end case;
end process; 
end architecture tt; --Finalización de la arquitectura