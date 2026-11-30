-- File: heldButtons_tb.vhd
-- Group: 36
-- Authors: Gabriel Dryer; Jeromey Gong; Joshua Po
-- Purpose: tests for held buttons
-- Responsibility: The named authors are responsible for this code
-- and can explain its design, implementation, and verification.
-- Adapted material: None
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY heldButtons_tb is
END heldButtons_tb;

ARCHITECTURE Behaviour of heldButtons_tb is
COMPONENT plrStates IS
PORT (clock : in std_logic;
		e : in std_logic_vector(2 downto 0);
		nextState : in std_logic;
		BCDIn : in std_logic_vector(3 downto 0);
		hardReset : in std_logic;
		softReset : in std_logic;
		LED : out std_logic_vector(7 downto 0);
		running : out std_logic;
		currPLr : out std_logic_vector(3 downto 0);
		plr1 : out std_logic_vector(3 downto 0);
		plr2 : out std_logic_vector(3 downto 0));

END COMPONENT;

COMPONENT getKeyPress is
PORT (clk : in std_logic;
		key : in std_logic;
		keyPress : out std_logic);
END COMPONENT;

	--for clock generation
	constant clk_hz : integer := 50e6; --f = 50 Mhz clock
	constant clk_period : time := 1 sec / clk_hz; --1/f = T = 20 ns period

	--DUT signals required
	signal tb_key : std_logic := '1';
	signal tb_keyOut : std_logic := '1';
	SIGNAL tb_clock : std_logic := '1'; --DUT's clock input. Assign the clock a starting value for Modelsim
	signal tb_led : std_logic_vector(7 downto 0) := "00000001";
	signal tb_currPlr : std_logic_vector(3 downto 0) := "0001";
	signal tb_running : std_logic := '0';
	signal tb_plr1, tb_plr2 : std_logic_vector(3 downto 0) := "1111";
	
	
	BEGIN
	
		u1: getKeyPress PORT MAP(tb_clock, tb_key, tb_keyOut);
		DUT : plrStates
		PORT MAP(tb_clock, "100", tb_keyOut, "1001", '0', '0', tb_led, tb_running, tb_currPlr, tb_plr1, tb_plr2);

		--Simple assignment statement that inverts the clock ever clk_period/2 to create 
		--a constant clock signal for our simulations
		tb_clock <= NOT tb_clock after clk_period / 2;
		process
		begin
		tb_key <= '0' ; wait for 0.03 sec;
		tb_key <= '1' ; wait for 0.03 sec;
		
	end process;
END Behaviour;
