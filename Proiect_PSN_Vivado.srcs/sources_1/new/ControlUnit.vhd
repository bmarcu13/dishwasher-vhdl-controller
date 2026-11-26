library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ControlUnit is
    Port ( 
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
        RAM_WE : out std_logic  := '0';
        RAM_DIN : out std_logic_vector (9 downto 0);
        
        --debug
        DBG_STATE : out std_logic_vector (2 downto 0)
        );
           
end ControlUnit;

architecture Behavioral of ControlUnit is
begin
process(RST, PAUSE, SL, SR, OK)

variable state : natural := 0;
variable mode_sel : std_logic := '0';
variable preset_sel : natural := 0;
variable man_sel : natural := 0; 

begin
    if RST = '1' then 
        state := 0;
    end if;
    
    case state is
        when 0 => --inactiva, RST activ
            if RST = '0' then
                state := 1;
                mode_sel := '0';
                preset_sel := 0;
                man_sel := 0;
                RAM_WE <= '0';
            end if;
        when 1 => --inactiva, RST inactiv
            if OK = '0' and (SL = '1' or SR = '1')  then
                mode_sel := not mode_sel;
            elsif OK = '1' then
                if mode_sel = '0' then
                    state := 2;
                else 
                    state := 3;
                end if;
            end if;
        when 2 => --alegere program prestabilit
            if OK = '0' then
                if SL = '1' then preset_sel := (preset_sel - 1) mod 5;
                elsif SR = '1' then preset_sel := (preset_sel + 1) mod 5;
                end if;
            else 
                --incarcare in RAM parametrii program 
                ROM_ADDR <= std_logic_vector(to_unsigned(preset_sel, 3)) after 2 ns;
                RAM_WE <= '1';
                RAM_DIN <= ROM_DATA_BUS after 5 ns;
                RAM_WE <= '0' after 10 ns;
                state := 7; --prima stare de spalare
            end if;
        when 3 => --selectare manuala treapta temperatura 
            if OK = '0' then
                if SL = '1' then man_sel := (man_sel - 1) mod 3;
                elsif SR = '1' then man_sel := (man_sel + 1) mod 3;
                end if;
            else 
                --incarcare in RAM temperatura
                state := 4;
            end if;
        when 4 => --selectare manuala timp
            if OK = '0' then
                if SL = '1' then man_sel := (man_sel - 1) mod 3;
                elsif SR = '1' then man_sel := (man_sel + 1) mod 3;
                end if;
            else 
                --incarcare in RAM timp spalare
                state := 5;
            end if;
        when 5 =>
            if OK = '0' then
                if SL = '1' then man_sel := (man_sel - 1) mod 1;
                elsif SR = '1' then man_sel := (man_sel + 1) mod 1;
                end if;
            else 
                --incarcare in RAM prespalare activata/dezactivata
                state := 6;
            end if;
         when 6 =>
            if OK = '0' then
                if SL = '1' then man_sel := (man_sel - 1) mod 1;
                elsif SR = '1' then man_sel := (man_sel + 1) mod 1;
                end if;
            else 
                --incarcare in RAM clatire suplimentara activata/dezactivata
                state := 7;
            end if;
         when others => null;
    end case;
    DBG_STATE <= std_logic_vector(TO_UNSIGNED(state, 3));
end process;


end Behavioral;
