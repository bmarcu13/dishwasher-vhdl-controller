library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity uc_testbench is
end uc_testbench;

architecture Behavioral of uc_testbench is

component ControlUnit
port (
    --master input 
    RST : in STD_LOGIC;
    PAUSE : in STD_LOGIC;
    CLK : in STD_LOGIC;
    SL : in STD_LOGIC;
    SR : in STD_LOGIC;
    OK : in STD_LOGIC;
        
    --command input ports
    RAM_DOUT : in std_logic_vector (9 downto 0);
    ROM_DATA_BUS : in std_logic_vector (9 downto 0); 
        
    --command output ports
    ROM_ADDR : out std_logic_vector (2 downto 0);
    RAM_WE : out std_logic;
    RAM_DIN : out std_logic_vector (9 downto 0);
        
    --debug
    DBG_STATE : out std_logic_vector(2 downto 0)
);
end component;

signal ROM_DATA_BUS : std_logic_vector (9 downto 0);
signal ROM_ADDR : std_logic_vector (2 downto 0);

signal RAM_DIN : std_logic_vector (9 downto 0);
signal RAM_DOUT : std_logic_vector (9 downto 0);
signal RAM_WE : std_logic;

signal DBG_STATE : std_logic_vector (2 downto 0);

signal CLK : std_logic;
signal SL : std_logic;
signal SR : std_logic;
signal OK : std_logic;
signal PAUSE  : std_logic;
signal RST : std_logic;

constant clock_period : time := 1 ns;

begin
circ : ControlUnit port map(
    RST => RST,
    PAUSE => PAUSE,
    CLK => CLK,
    SL => SL,
    SR => SR, 
    OK => OK,
    RAM_DIN => RAM_DIN,
    RAM_DOUT => RAM_DOUT,
    ROM_ADDR => ROM_ADDR,
    ROM_DATA_BUS => ROM_DATA_BUS,
    RAM_WE => RAM_WE, 
    DBG_STATE => DBG_STATE
);

--clock: process 
--begin
--    CLK <= '1';
--    wait for clock_period;
--    CLK <= '0';
--    wait for clock_period;
--end process;

simulate: process
begin
    wait for 20 ns;
    RST <= '1'; wait for 10 ns;
    RST <= '0'; wait for 10 ns;
    
    OK <= '1'; wait for 10 ns;
    OK <= '0'; wait for 10 ns;
    
    --cycling preset modes 2 times => expected: 2
    SR <= '1'; wait for 10 ns;
    SR <= '0'; wait for 10 ns;
    SR <= '1'; wait for 10 ns;
    SR <= '0'; wait for 10 ns;
    
    OK <= '1'; wait for 10 ns;
    OK <= '0'; wait for 10 ns;
end process;

end Behavioral;
