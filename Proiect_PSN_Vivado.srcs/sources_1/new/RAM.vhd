library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity RAM is
    Port ( 
        --input ports       
        WE : in STD_LOGIC;
        CLK : in STD_LOGIC;
        DIN : in std_logic_vector (9 downto 0);
        RST : in std_logic;
        
        --out ports 
        DOUT : out std_logic_vector (9 downto 0));
end RAM;

architecture Behavioral of RAM is

begin
process (CLK)
variable data : std_logic_vector(9 downto 0) := (others => '0');
begin
    if rising_edge(CLK) then
        if WE = '1' then
            data := DIN;
        end if;
        DOUT <= data;
    end if;
end process;

end Behavioral;
