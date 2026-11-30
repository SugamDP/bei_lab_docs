library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity and_gate is
	PORT (x: IN STD_LOGIC;
			y: IN STD_LOGIC;
			z: OUT STD_LOGIC);
end and_gate;

architecture dataflow of and_gate is
begin
	z <= x AND y;
end dataflow;

