Library IEEE;
USE IEEE.std_logic_1164.all;
USE IEEE.std_logic_unsigned.all;

Entity cont is
port (
		clock,clear : in std_logic;
		op : in std_logic_vector(1 downto 0);
		a : in std_logic_vector(3 downto 0);
      q : out std_logic_vector(3 downto 0)
		);
end cont;

architecture arq of cont is

begin

process(clear, clock)
	variable count: std_logic_vector(3 downto 0);
begin

	if clear = '1' then
		count := "0000";
	elsif clock'event and clock = '1' then
		if op = "11" then
			count := count + 1;
		elsif op = "01" then
			count := a;
		elsif op = "00" then
			count := count;
		elsif op = "10" then
			count := count - 1;
		end if;
	end if;
	q <= count;
	
end process;
end arq;
