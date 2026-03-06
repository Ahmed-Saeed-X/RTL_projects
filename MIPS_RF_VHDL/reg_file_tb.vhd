----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/06/2026 12:20:37 AM
-- Design Name: 
-- Module Name: reg_file_tb - Behavioral.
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

entity reg_file_tb is
--  Port ( );
end reg_file_tb;

architecture Behavioral of reg_file_tb is
    component reg_file is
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
    end component;
    signal clk: std_logic := '1';
    signal w_en: std_logic := '0';
    signal w_addr: std_logic_vector(4 DOWNTO 0) := (others => '0');
    signal w_data: std_logic_vector(31 DOWNTO 0) := (others => '0');
    signal r_addr1: std_logic_vector(4 DOWNTO 0) := (others => '0');
    signal r_data1: std_logic_vector(31 DOWNTO 0) := (others => '0');
    signal r_addr2: std_logic_vector(4 DOWNTO 0) := (others => '0');
    signal r_data2: std_logic_vector(31 DOWNTO 0) := (others => '0');
begin
    
    --DUT instantiation
	DUT: reg_file port map(
	   clk => clk,     
       Read_reg1 => r_addr1,
       Read_data1 => r_data1,
       Read_reg2 => r_addr2,
       Read_data2 => r_data2,
       Write_reg => w_addr,
       WRITE_data => w_data,
       Reg_Write => w_en
    );
    
    --CLK configuration
    process
	begin
		while true loop
			clk <= '1';
			wait for 0.5 ns;
			clk <= '0';
			wait for 0.5 ns;
		end loop;
	end process;
    
    --Test Sequence
    stim_proc: process
    begin
        -- reset
        w_en <= '0';
        w_addr <= (others => '0');
        w_data <= (others => '0');
        r_addr1 <= (others => '0');
        r_addr2 <= (others => '0');
        wait for 1 ns;

        -- write to x1 and read x1 annd x0
        w_addr  <= b"00001";  --x1         
        w_data  <= x"000000AA";     
        w_en    <= '1'; --write enabled
        r_addr1 <= "00001"; --read same register
        r_addr2 <= "00000"; --x0
       
        wait for 1 ns;
        w_en <= '0';
        wait for 1 ns;
        
        -- Write to x2 and read x2 and x1  
        w_addr  <= "00010"; -- x2
        w_data  <= x"12345678";
        w_en    <= '1'; --write enabled
        r_addr1 <= "00010"; -- read same register
        r_addr2 <= "00001"; -- x1
        
        wait for 1 ns;
        w_en <= '0';
        wait for 1 ns;
        
        -- Write to x1 again to overwrite it and read x2 and x1  
        w_addr  <= "00001"; -- x2
        w_data  <= x"000000BB";
        w_en    <= '1'; --write enabled
        r_addr1 <= "00010"; -- x2
        r_addr2 <= "00001"; -- x1
        
        wait for 1 ns;
        w_en <= '0';
        wait for 1 ns;

        -- write to x0 (should be ignored) and read x0 and x1
        w_addr  <= "00000"; --x0      
        w_data  <= x"FFFFFFFF"; -- should not write
        w_en    <= '1'; --write enabled
        r_addr1 <= "00000"; --x0
        r_addr2 <= "00001"; --x1
        
        wait for 1 ns;
        w_en <= '0';
        wait for 1 ns;

        --Write disabled, register should not change
        w_addr  <= "00011";  -- x3
        w_data  <= x"DEADBEEF";
        w_en    <= '0';  -- write disabled
        r_addr1 <= "00011"; --x3
        r_addr2 <= "00010"; -- x2
        wait for 1 ns;
        
        --write to x20 and read x20 and x2
        w_addr  <= "10100"; -- x20
        w_data  <= x"12300678";
        w_en    <= '1'; --write enabled
        r_addr1 <= "10100"; -- read same register
        r_addr2 <= "00010"; -- x2
        
        wait for 1 ns;
        w_en <= '0';
        wait for 1 ns;
        
        --write to x31 and read x31 and x2
        w_addr  <= "11111"; -- x31
        w_data  <= x"0000001f";
        w_en    <= '1'; --write enabled
        r_addr1 <= "11111"; -- read same register x31
        r_addr2 <= "00010"; -- x2
        
        wait for 1 ns;
        w_en <= '0';
        wait for 1 ns;
        
        --Read registers including x0
        r_addr1 <= "00000"; -- x0
        r_addr2 <= "00001"; -- x1
        wait for 1 ns;

        wait; -- stop simulation
    end process;

end Behavioral;
