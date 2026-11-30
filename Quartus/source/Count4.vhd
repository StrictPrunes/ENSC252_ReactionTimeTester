-- File: Count4.vhd
-- Group: 36
-- Authors: Gabriel Dryer; Jeromey Gong; Joshua Po
-- Purpose: 4 bit counter; increments on clock
-- Responsibility: The named authors are responsible for this code
-- and can explain its design, implementation, and verification.
-- Adapted material: None
library ieee;
use ieee.std_logic_1164.all;
Use ieee.numeric_std.all;

ENTITY Count4 IS
PORT (d : in std_logic_vector(3 downto 0);
		e : in std_logic;
		clk_e : in std_logic;
		l : in std_logic;
		clock : in std_logic;
		q : out std_logic_vector(3 downto 0));

END Count4;

ARCHITECTURE logicFunc OF Count4 IS
signal tempQ : unsigned(3 downto 0) := "0000";
BEGIN

process (clock, l)
begin
	if rising_edge(clock) then
		if l = '1' and clk_e = '1' then
			tempQ <= unsigned(d);
		elsif e = '1' AND clk_e = '1' then
			tempQ <= tempQ + 1;
		end if;
	end if;

end process;

q <= std_logic_vector(tempQ);

END logicFunc;