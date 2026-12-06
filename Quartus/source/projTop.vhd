-- File: projTop.vhd
-- Group: 36
-- Authors: Jeromey Gong; Gabriel Dryer; Joshua Po
-- Purpose: Top level; instantiates source files, maps to board, and displays to hexes
-- Responsibility: The named authors are responsible for this code
-- and can explain its design, implementation, and verification.
-- Adapted material: https://docs.altera.com/r/docs/683082/25.1/quartus-prime-pro-edition-user-guide/data-synchronization-register-chains
--							Informed the two flip flop synchronizer used on the asynchonous inputs
library ieee;
use ieee.std_logic_1164.all;
Use ieee.numeric_std.all;

ENTITY projTop IS
PORT (CLOCK_50 : in std_logic;
		KEY : in std_logic_vector(3 downto 0);
		SW : in std_logic_vector(9 downto 0);
		LEDR : out std_logic_vector(9 downto 0);
		HEX0, HEX1, HEX2, HEX3, HEX4, HEX5 : out std_logic_vector(6 downto 0) := "0000000");

END projTop;

ARCHITECTURE logicFunc OF projTop IS
COMPONENT PreScale IS
PORT (clock : in std_logic;
		speed : in std_logic_vector(1 downto 0);
		f : out std_logic);
END COMPONENT;

COMPONENT getSpeed IS
PORT (clock : in std_logic;
		e : in std_logic;
		ins : in std_logic_vector(2 downto 0);
		mkSelection : in std_logic;
		f : out std_logic_vector(1 downto 0) := "01");

END COMPONENT;

COMPONENT BCDCount IS
PORT (e0 : in std_logic;
		clear : in std_logic;
		clk_e : in std_logic;
		clock : in std_logic;
		BCD0 : out std_logic_vector(3 downto 0));

END COMPONENT;

COMPONENT SegDecoder IS
Port ( D : in std_logic_vector( 3 downto 0 ); 
		Y : out std_logic_vector( 6 downto 0 ) );
END COMPONENT;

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

COMPONENT findWin IS
PORT (clock : in std_logic;
		e : in std_logic;
		goal : in std_logic_vector(3 downto 0);
		plrOut1 : in std_logic_vector(3 downto 0);
		plrOut2 : in std_logic_vector(3 downto 0);
		win : out std_logic_vector(3 downto 0));

END COMPONENT;

COMPONENT getRandNum IS
PORT (e : in std_logic;
		clock : in std_logic;
		rand : out std_logic_vector(3 downto 0));
END COMPONENT;

COMPONENT getKeyPress is
PORT (clk : in std_logic;
		key : in std_logic;
		keyPress : out std_logic);
END COMPONENT;

signal clkE, enable, startTest: std_logic := '0';
signal currentPlr : std_logic_vector(3 downto 0) := "1111";
signal speed : std_logic_vector(1 downto 0) := "00";
signal tempPlrOut, plrOut1, plrOut2, randNum, win: std_logic_vector(3 downto 0) := "0000";
signal state : std_logic_vector(7 downto 0);
signal keyPress: std_logic;
signal ePrev, eNow : std_logic_vector(2 downto 0);
signal softPrev, softNow, hardPrev, hardNow : std_logic;

BEGIN

process(CLOCK_50)
begin
if rising_edge(CLOCK_50) then
	eNow <= SW(9 downto 7);
	ePrev <= eNow;
	softNow <= SW(0);
	softPrev <= softNow;
end if;
end process;

process(CLOCK_50, SW(1))
begin
    if SW(1) = '1' then
        hardNow <= '1';
        hardPrev <= '1';
    elsif rising_edge(CLOCK_50) then
        hardNow <= '0';
        hardPrev <= hardNow;
    end if;
end process;

u1: getKeyPress PORT MAP(CLOCK_50, KEY(0), keyPress);
u2: getRandNum PORT MAP(state(0) OR hardPrev, CLOCK_50, randNum);
u3: getSpeed PORT MAP(CLOCK_50, state(0), ePrev, keyPress, speed); --left 3 switches to select speed, key(0) to save selection
u4: PreScale PORT MAP(CLOCK_50, speed, clkE);
u5: plrStates PORT MAP(CLOCK_50, ePrev, keyPress, tempPlrOut, hardPrev, softPrev, state, startTest, currentPlr, plrOut1, plrOut2); 
--KEY(0) proceeds to next state, SW(1) hard reset, SW(0) soft reset, current state displayed on leds
u6: BCDCount PORT MAP(startTest, not startTest, clkE, CLOCK_50, tempPlrOut);
u7: findWin PORT MAP(CLOCK_50, state(7), randNum, plrOut1, plrOut2, win);

LEDR(7 downto 0) <= state;
LEDR(9 downto 8) <= speed;

mapHex0: SegDecoder PORT MAP(tempPlrOut, HEX0); --increasing number
mapHex1: SegDecoder PORT MAP(randNum, HEX1); --goal
mapHex3: SegDecoder PORT MAP(plrOut1, HEX3); --plr1 stopped num
mapHex2: SegDecoder PORT MAP(plrOut2, HEX2); --plr2 stopped num
mapHex4: SegDecoder PORT MAP(win, HEX4); --winning plr
mapHex5: SegDecoder PORT MAP(currentPlr, HEX5); --current plr

END logicFunc;