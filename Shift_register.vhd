----- This is a serial in serial out shift register --


library IEEE;
use IEEE.STD_logic_1164.ALL;

entity shift_register is 
	Port (
		clk 	: in STD_LOGIC;
		data_in	: in STD_LOGIC;
		clk_bt	: in STD_LOGIC;
		
		reset	: in STD_LOGIC;
		
		A 		: out STD_LOGIC;
		B 		: out STD_LOGIC;
		C 		: out STD_LOGIC;
		D 		: out STD_LOGIC; 
	);
end shift_register;

architecture Behavioral of shift_register is
	signal shift_reg : std_logic_vector(3 downto 0) := "0000";
	
	signal reset_op1 : STD_LOGIC;
	signal reset_op2 : STD_LOGIC;
	signal reset_filt : STD_LOGIC; 

	
	signal clk_bt_op1 : STD_LOGIC;
	signal clk_bt_op2 : STD_LOGIC;
	signal clk_bt_filt : STD_LOGIC; 

	
begin 
	A <= shift_reg(0);
	B <= shift_reg(1);
	C <= shift_reg(2);
	D <= shift_reg(3);
	
	process(clk)
	begin
	
	
	
	if falling_edge(clk) then 
	
	reset_op1 <= reset;
	reset_op2 <= reset_op1; 
	reset_filt <= reset_op2; 
	
	clk_bt_op1 <= clk_bt;
	clk_bt_op2 <= clk_bt_op1;
	clk_bt_filt <= clk_bt_op2; 
			
			if reset_filt = '1' then
			shift_reg <= "0000";
			
			elsif ((data_in = '1') and (clk_bt_filt = '1')) then  -- Legg inn stepfunksjon som gjør at man sørger for at det bare er et steg per trykk
				if (shift_reg = "0000") then 
					shift_reg <= "0001";
		
				else
					shift_reg <= shift_reg(2 downto 0) & '0';
				end if;
			end if;	
	end if;
	end process;
		
end Behavioral;
		
		
	