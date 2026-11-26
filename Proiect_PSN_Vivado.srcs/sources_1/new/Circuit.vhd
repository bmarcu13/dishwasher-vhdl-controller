library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Circuit is
Port ( 
    RST : in STD_LOGIC;
    PAUSE : in STD_LOGIC;
    CLK : in STD_LOGIC;
    SL : in STD_LOGIC;
    SR : in STD_LOGIC;
    OK : in STD_LOGIC
);
end Circuit;

architecture Behavioral of Circuit is

component ControlUnit 
port(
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
    DBG_STATE : out std_logic_vector (2 downto 0)
);
end component;

component RAM
port(
    --input ports       
    WE : in STD_LOGIC;
    CLK : in STD_LOGIC;
    DIN : in std_logic_vector (9 downto 0);
    RST : in std_logic;
        
    --out ports 
    DOUT : out std_logic_vector (9 downto 0)
);
end component;

component ROM 
port(
    --input ports
    CLK : in STD_LOGIC;
    ROM_ADDR : in STD_LOGIC_VECTOR (2 downto 0);
           
    --output ports
    ROM_DATA_BUS : out STD_LOGIC_VECTOR (9 downto 0)
);
end component;

signal RAM_WE : std_logic := '0';
signal RAM_DOUT : std_logic_vector (9 downto 0);
signal RAM_DIN : std_logic_vector (9 downto 0);

signal ROM_ADDR : std_logic_vector (2 downto 0);
signal ROM_DATA_BUS : std_logic_vector (9 downto 0);

--debug
signal DBG_STATE : std_logic_vector (2 downto 0);

begin

CU : ControlUnit port map (
    RST => RST,
    PAUSE => PAUSE,
    CLK => CLK,
    SL => SL,
    SR => SR,
    OK => OK,
    
    RAM_DOUT => RAM_DOUT,
    RAM_DIN => RAM_DIN,
    RAM_WE => RAM_WE,
    
    ROM_ADDR => ROM_ADDR,
    ROM_DATA_BUS => ROM_DATA_BUS,
    
    DBG_STATE => DBG_STATE
);

mRAM : RAM port map (
    CLK => CLK,
    RST => RST,
    
    WE => RAM_WE,
    DIN => RAM_DIN,
    DOUT => RAM_DOUT
);

mROM : ROM port map (
    CLK => CLK,
    ROM_ADDR => ROM_ADDR,
    ROM_DATA_BUS => ROM_DATA_BUS
);
 
end Behavioral;
