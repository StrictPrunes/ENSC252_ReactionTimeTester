-- File: getRandNum.vhd
-- Group: 36
-- Authors: Gabriel Dryer, Jeromey Gong, Joshua Po
-- Purpose: Upcounter to latch a random number when enabled
-- Responsibility: The named authors are responsible for this code
-- and can explain its design, implementation, and verification.
-- Adapted material: None
library ieee;
use ieee.std_logic_1164.all;
Use ieee.numeric_std.all;

ENTITY getRandNum IS
PORT (e : in std_logic;
		clock : in std_logic;
		rand : out std_logic_vector(3 downto 0));

END getRandNum;

ARCHITECTURE logicFunc OF getRandNum IS
COMPONENT BCDCount IS
PORT (e0 : in std_logic;
		clear : in std_logic;
		clk_e : in std_logic;
		clock : in std_logic;
		BCD0 : out std_logic_vector(3 downto 0));

END COMPONENT;
		signal temp : std_logic_vector(3 downto 0) := "0000";
BEGIN

process(e, clock)
begin
	if rising_edge(clock) and e = '1' then
		rand <= temp;
	end if;
end process;

u1: BCDCount PORT MAP('1', '0', '1', clock, temp);


END logicFunc;