library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Memory is
Port ( 
    CLK : in std_logic;
    RST : in  std_logic; 

    TRANSFER : in std_logic;
    RAM_DIN : out std_logic_vector (9 downto 0);
    RAM_WE : in std_logic;
    ROM_ADDR : in std_logic_vector (2 downto 0);
    
    ROM_DATA_BUS : in std_logic_vector (9 downto 0);
    RAM_DOUT : in std_logic_vector (9 downto 0)
);
end Memory;

architecture Behavioral of Memory is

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

begin

mRAM : RAM port map (
    CLK => CLK,
    RST => RST,
    
    WE => RAM_WE,
    DIN => RAM_DOUT,
    DOUT => RAM_DIN
);

mROM : ROM port map (
    CLK => CLK,
    ROM_ADDR => ROM_ADDR,
    ROM_DATA_BUS => ROM_DATA_BUS
);
process (CLK)
begin
if rising_edge(CLK) then
    if TRANSFER = '1' then
        RAM_DIN <= ROM_DATA_BUS;
    end if;
end if;
end process;

end Behavioral;
