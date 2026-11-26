library ieee;
use ieee.std_logic_1164.all;

entity MyEntity is
  port (
    a : in std_logic;
    b : in std_logic;
    c : out std_logic
  );
end entity MyEntity;

architecture Behavioral of MyEntity is
begin
  -- Process 1: Sensitivity list includes signal 'a'
  process (a, b)
  begin
    if a = '1' then
      c <= a;
    elsif b = '1' then
      c <= b;
    end if;
  end process;

end architecture Behavioral;