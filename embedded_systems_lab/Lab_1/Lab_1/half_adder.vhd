library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity half_adder is
	PORT (x, y: IN STD_LOGIC;
			sum, carry: OUT STD_LOGIC);
end half_adder;

architecture dataflow of half_adder is
begin
	sum <= x XOR y;
	carry <= x AND y;
end dataflow;

