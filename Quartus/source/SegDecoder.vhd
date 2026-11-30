-- File: SegDecoder.vhd
-- Group: 36
-- Authors: Gabriel Dryer; Jeromey Gong; Joshua Po
-- Purpose: Converts a 4 bit binary number into a 7 bit to display the corresponding hexadecimal value on a HEX
-- Responsibility: The named authors are responsible for this code
-- and can explain its design, implementation, and verification.
-- Adapted material: None
LIBRARY ieee;
USE ieee.std_logic_1164.all;
ENTITY SegDecoder IS
Port ( D : in std_logic_vector( 3 downto 0 ); 
		Y : out std_logic_vector( 6 downto 0 ) );
END SegDecoder;
ARCHITECTURE LogicFunc OF SegDecoder IS
	BEGIN

		with D select
			Y <= "1000000" when "0000",
				"1111001" when "0001",
				"0100100" when "0010",
				"0110000" when "0011",
				"0011001" when "0100",
				"0010010" when "0101",
				"0000010" when "0110",
				"1111000" when "0111",
				"0000000" when "1000",
				"0011000" when "1001",
				"0001000" when "1010",
				"0000011" when "1011",
				"0100111" when "1100",
				"0100001" when "1101",
				"0000110" when "1110",
				"1111111" when "1111"; --disable hex
				
End LogicFunc;