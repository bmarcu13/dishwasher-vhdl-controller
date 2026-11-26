library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ROM is
    Port ( 
           --input ports
           CLK : in STD_LOGIC;
           ROM_ADDR : in STD_LOGIC_VECTOR (2 downto 0);
           
           --output ports
           ROM_DATA_BUS : out STD_LOGIC_VECTOR (9 downto 0)
           );
end ROM;

architecture Behavioral of ROM is

begin

ROM: process(CLK)
type rom_matrix is array(0 to 4) of std_logic_vector(9 downto 0);
constant rom_data : rom_matrix := ("1100011000", "0110101010", "XX01111001", "1110001111", "0100001101");
begin
    if rising_edge(CLK) then
        ROM_DATA_BUS <= rom_data(TO_INTEGER(unsigned(ROM_ADDR)));
    end if;
end process;
end Behavioral;
