library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity nr_sim is
end nr_sim;

architecture Behavioral of nr_sim is

component MyEntity 
port (
    a : in std_logic;
    b : in std_logic;
    c : out std_logic
);
end component;

signal a : std_logic;
signal b : std_logic;
signal c : std_logic;

begin

nrt : MyEntity port map (
    a => a,
    b => b,
    c => c
);

sim: process 
begin

a <= '1'; wait for 20 ns;
b <= '1'; wait for 20 ns;
b <= '0'; wait for 20 ns;

end process;

end Behavioral;
