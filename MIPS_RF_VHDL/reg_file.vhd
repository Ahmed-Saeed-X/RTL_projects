----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Ahmed Saeed Mohamed
-- 
-- Create Date: 03/05/2026 11:56:49 PM
-- Design Name: 
-- Module Name: reg_file - Behavioral.
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.std_logic_unsigned.ALL;


entity reg_file is
  Port ( 
    clk        : in  std_logic;
    Read_reg1  : in  std_logic_vector (4 downto 0);
    Read_data1 : out std_logic_vector (31 downto 0);
    Read_reg2  : in  std_logic_vector (4 downto 0);
    Read_data2 : out std_logic_vector (31 downto 0);
    Write_reg  : in  std_logic_vector (4 downto 0);
    WRITE_data : in  std_logic_vector (31 downto 0);
    Reg_Write  : in  std_logic
  );
end reg_file;

architecture Behavioral of reg_file is
    type mem_type is array (0 to 31) of std_logic_vector (31 downto 0);
    signal REG_FILE :mem_type;
begin
    reg_process: process(clk)
    begin
        if falling_edge(clk) then
            if Reg_Write = '1' then
                if(Write_reg /= "00000") then  --Xo is always = 0 so ignore any writing to it
                    REG_FILE(to_integer(unsigned(Write_reg))) <= WRITE_data;
                end if;
            end if;
        end if;
    end process;
    --any read from X0 will be 0 (X0 is always ZERO)
    Read_data1 <= (others => '0') when Read_reg1 = "00000"
                  else REG_FILE(to_integer(unsigned(Read_reg1)));

    Read_data2 <= (others => '0') when Read_reg2 = "00000"
                  else REG_FILE(to_integer(unsigned(Read_reg2)));
end Behavioral;



    