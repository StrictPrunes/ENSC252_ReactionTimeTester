-- File: getKeyPress.vhd
-- Group: 36
-- Authors: Gabriel Dryer; Jeromey Gong; Joshua Po
-- Purpose: gets a keypress on the main clock
-- Responsibility: The named authors are responsible for this code
-- and can explain its design, implementation, and verification.
-- Adapted material: https://docs.altera.com/r/docs/683082/25.1/quartus-prime-pro-edition-user-guide/data-synchronization-register-chains
--							Informed the two flip flop synchronizer used on the asynchonous inputs
--							https://stem-lab-fpga.vercel.app/lab_2/debounce - informed the debouncing implementation
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

ENTITY getKeyPress is
PORT (clk : in std_logic;
		key : in std_logic;
		keyPress : out std_logic);
END getKeyPress;

ARCHITECTURE logicFunc of getKeyPress is
	signal keyNow, keyPrev : std_logic := '1';
	signal keyDebounced : std_logic := '0';
	signal keyDebouncedPrev : std_logic := '0';
	signal cnt : unsigned(19 downto 0) := (others => '0');
	signal debounce : unsigned(19 downto 0) := (others => '1');
BEGIN

process(clk)
begin
	if rising_edge(clk) then
      keyNow <= key;
		keyPrev <= keyNow;
		
		--debounce
		if (not keyPrev) = keyDebounced then
			cnt <= (others => '0');
		else
			if cnt = debounce then
				keyDebounced <= not keyPrev;
				cnt <= (others => '0');
			else
				cnt <= cnt + 1;
			end if;
		end if;

      keyDebouncedPrev <= keyDebounced;
      if (keyDebounced = '1') and (keyDebouncedPrev = '0') then
			keyPress <= '1';
      else
			keyPress <= '0';
		end if;
	end if;
end process;
  
END logicFunc;