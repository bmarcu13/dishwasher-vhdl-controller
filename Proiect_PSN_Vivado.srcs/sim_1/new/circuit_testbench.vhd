library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity circuit_testbench is
end circuit_testbench;

architecture Behavioral of circuit_testbench is

component Circuit
port (
    --master input 
    RST : in STD_LOGIC;
    PAUSE : in STD_LOGIC;
    CLK : in STD_LOGIC;
    SL : in STD_LOGIC;
    SR : in STD_LOGIC;
    OK : in STD_LOGIC
);
end component;

signal CLK : std_logic;
signal SL : std_logic;
signal SR : std_logic;
signal OK : std_logic;
signal PAUSE  : std_logic;
signal RST : std_logic;

constant clock_period : time := 1 ns;

begin
circ : Circuit port map(
    RST => RST,
    PAUSE => PAUSE,
    CLK => CLK,
    SL => SL,
    SR => SR, 
    OK => OK
);

clock: process 
begin
    CLK <= '1';
    wait for clock_period;
    CLK <= '0';
    wait for clock_period;
end process;

simulate: process
begin
    wait for 20 ns;
    RST <= '1'; wait for 10 ns;
    RST <= '0'; wait for 10 ns;
    
    OK <= '1'; wait for 10 ns;
    OK <= '0'; wait for 10 ns;
    
    SL <= '1'; wait for 10 ns;
    SL <= '0'; wait for 10 ns;
    SL <= '1'; wait for 10 ns;
    SL <= '0'; wait for 10 ns;
    
    OK <= '1'; wait for 10 ns;
    OK <= '0'; wait for 10 ns;
end process;

end Behavioral;
