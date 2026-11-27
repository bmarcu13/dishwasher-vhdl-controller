library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_rom is
end tb_rom;

architecture Behavioral of tb_rom is

component ROM is 
Port (
    --input ports
    CLK : in STD_LOGIC;
    ROM_ADDR : in STD_LOGIC_VECTOR (2 downto 0);
           
    --output ports
    ROM_DATA_BUS : out STD_LOGIC_VECTOR (9 downto 0)
);          
end component;  

component RAM 
port(
    WE : in STD_LOGIC;
    CLK : in STD_LOGIC;
    DIN : in std_logic_vector (9 downto 0);
    RST : in std_logic;
    --out ports 
    DOUT : out std_logic_vector (9 downto 0)
);    
end component; 

signal ROM_ADDR : STD_LOGIC_VECTOR (2 downto 0);
signal WE : STD_LOGIC;
signal ROM_DATA_BUS : STD_LOGIC_VECTOR (9 downto 0);
signal rdin : STD_LOGIC_VECTOR (9 downto 0);
signal rdout : STD_LOGIC_VECTOR (9 downto 0);

signal RAM_DIN : STD_LOGIC_VECTOR (9 downto 0);
signal RAM_DOUT : STD_LOGIC_VECTOR (9 downto 0);

signal clock : std_logic := '0';
constant clk_period : time := 2 ns;

begin
ROM_inst : ROM port map(
    CLK => clock,
    ROM_ADDR => ROM_ADDR,
    ROM_DATA_BUS => ROM_DATA_BUS
);

RAM_inst : RAM port map(
    CLK => clock,
    WE => WE,
    DIN => RAM_DIN,
    RST => '0',
    DOUT => RAM_DOUT
);

clk_process: process 
begin
    clock <= '1';
    wait for clk_period;
    clock <= '0';
    wait for clk_period;
end process;

process
begin
    RAM_DIN <= ROM_DATA_BUS;
    ROM_ADDR <= "000"; wait for 100 ns;
    RAM_DIN <= "1111111111";
    WE <= '1', '0' after 10 ns;
    wait for 100 ns;
    ROM_ADDR <= "001"; wait for 100 ns;
    ROM_ADDR <= "010"; wait for 100 ns;
    ROM_ADDR <= "011"; wait for 100 ns;
    ROM_ADDR <= "100"; wait for 100 ns;
end process;
                        
end Behavioral;
