Library IEEE;
USE IEEE.std_logic_1164.all;
USE IEEE.std_logic_unsigned.all;

--divisor de frequencia por 16
Entity Divfreq_1Hz is
port (clock,reset : in std_logic;-- frequencia de 27MHz
      q : out std_logic_vector(1 downto 0)); -- frequencia de 1 Hz
end Divfreq_1Hz;

architecture arq of Divfreq_1Hz is
begin

	process(clock,reset)
	variable count: std_logic_vector(24 downto 0);
	variable count_05Hz: std_logic_vector(25 downto 0);
	variable temp : std_logic_vector(1 downto 0);
	begin
		if reset = '1' then
		   count := (others => '0');
			count_05Hz := (others => '0');
		   temp := "00";
		elsif clock'event and clock = '1' then
                    if count = x"CDFE5F" then --(27M/2)-1 =13.499.999
		       count := (others => '0');
		       temp(0) := not temp(0);
		    else 
		       count := count + 1;
		    end if;
			 if count_05Hz = x"19BFCCF" then 
                count_05Hz := (others => '0');
                temp(1) := not temp(1);
            else 
                count_05Hz := count_05Hz + 1;
            end if;
		end if;
		
		q(0) <= temp(0);
		q(1) <= temp(1);
	end process;

end arq;