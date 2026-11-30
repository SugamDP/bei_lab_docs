library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity or_gate is
	PORT (x: IN STD_LOGIC;
			y: IN STD_LOGIC;
			z: OUT STD_LOGIC);
end or_gate;

architecture dataflow of or_gate is
begin
	z <= x OR y;
end dataflow;

