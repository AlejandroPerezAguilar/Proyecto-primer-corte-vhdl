-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 13.1.0 Build 162 10/23/2013 SJ Web Edition"

-- DATE "03/18/2026 12:05:12"

-- 
-- Device: Altera EP3C16F484C6 Package FBGA484
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIII;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIII.CYCLONEIII_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	microproyecto1 IS
    PORT (
	clk : IN std_logic;
	reset : IN std_logic;
	start : IN std_logic;
	stop : IN std_logic;
	led_alarma : BUFFER std_logic;
	ledfelicitacion : BUFFER std_logic;
	seguni_exceso : BUFFER std_logic_vector(6 DOWNTO 0);
	segdec_exceso : BUFFER std_logic_vector(6 DOWNTO 0);
	seguni_menos35 : BUFFER std_logic_vector(6 DOWNTO 0);
	segdec_menos35 : BUFFER std_logic_vector(6 DOWNTO 0)
	);
END microproyecto1;

-- Design Ports Information
-- led_alarma	=>  Location: PIN_J1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ledfelicitacion	=>  Location: PIN_J2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seguni_exceso[0]	=>  Location: PIN_D15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seguni_exceso[1]	=>  Location: PIN_A16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seguni_exceso[2]	=>  Location: PIN_B16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seguni_exceso[3]	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seguni_exceso[4]	=>  Location: PIN_A17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seguni_exceso[5]	=>  Location: PIN_B17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seguni_exceso[6]	=>  Location: PIN_F14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segdec_exceso[0]	=>  Location: PIN_B18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segdec_exceso[1]	=>  Location: PIN_F15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segdec_exceso[2]	=>  Location: PIN_A19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segdec_exceso[3]	=>  Location: PIN_B19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segdec_exceso[4]	=>  Location: PIN_C19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segdec_exceso[5]	=>  Location: PIN_D19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segdec_exceso[6]	=>  Location: PIN_G15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seguni_menos35[0]	=>  Location: PIN_E11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seguni_menos35[1]	=>  Location: PIN_F11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seguni_menos35[2]	=>  Location: PIN_H12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seguni_menos35[3]	=>  Location: PIN_H13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seguni_menos35[4]	=>  Location: PIN_G12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seguni_menos35[5]	=>  Location: PIN_F12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seguni_menos35[6]	=>  Location: PIN_F13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segdec_menos35[0]	=>  Location: PIN_A13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segdec_menos35[1]	=>  Location: PIN_B13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segdec_menos35[2]	=>  Location: PIN_C13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segdec_menos35[3]	=>  Location: PIN_A14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segdec_menos35[4]	=>  Location: PIN_B14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segdec_menos35[5]	=>  Location: PIN_E14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segdec_menos35[6]	=>  Location: PIN_A15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_G21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_H2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- stop	=>  Location: PIN_G3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- start	=>  Location: PIN_F1,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF microproyecto1 IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_reset : std_logic;
SIGNAL ww_start : std_logic;
SIGNAL ww_stop : std_logic;
SIGNAL ww_led_alarma : std_logic;
SIGNAL ww_ledfelicitacion : std_logic;
SIGNAL ww_seguni_exceso : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_segdec_exceso : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_seguni_menos35 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_segdec_menos35 : std_logic_vector(6 DOWNTO 0);
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \led_alarma~output_o\ : std_logic;
SIGNAL \ledfelicitacion~output_o\ : std_logic;
SIGNAL \seguni_exceso[0]~output_o\ : std_logic;
SIGNAL \seguni_exceso[1]~output_o\ : std_logic;
SIGNAL \seguni_exceso[2]~output_o\ : std_logic;
SIGNAL \seguni_exceso[3]~output_o\ : std_logic;
SIGNAL \seguni_exceso[4]~output_o\ : std_logic;
SIGNAL \seguni_exceso[5]~output_o\ : std_logic;
SIGNAL \seguni_exceso[6]~output_o\ : std_logic;
SIGNAL \segdec_exceso[0]~output_o\ : std_logic;
SIGNAL \segdec_exceso[1]~output_o\ : std_logic;
SIGNAL \segdec_exceso[2]~output_o\ : std_logic;
SIGNAL \segdec_exceso[3]~output_o\ : std_logic;
SIGNAL \segdec_exceso[4]~output_o\ : std_logic;
SIGNAL \segdec_exceso[5]~output_o\ : std_logic;
SIGNAL \segdec_exceso[6]~output_o\ : std_logic;
SIGNAL \seguni_menos35[0]~output_o\ : std_logic;
SIGNAL \seguni_menos35[1]~output_o\ : std_logic;
SIGNAL \seguni_menos35[2]~output_o\ : std_logic;
SIGNAL \seguni_menos35[3]~output_o\ : std_logic;
SIGNAL \seguni_menos35[4]~output_o\ : std_logic;
SIGNAL \seguni_menos35[5]~output_o\ : std_logic;
SIGNAL \seguni_menos35[6]~output_o\ : std_logic;
SIGNAL \segdec_menos35[0]~output_o\ : std_logic;
SIGNAL \segdec_menos35[1]~output_o\ : std_logic;
SIGNAL \segdec_menos35[2]~output_o\ : std_logic;
SIGNAL \segdec_menos35[3]~output_o\ : std_logic;
SIGNAL \segdec_menos35[4]~output_o\ : std_logic;
SIGNAL \segdec_menos35[5]~output_o\ : std_logic;
SIGNAL \segdec_menos35[6]~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \stop~input_o\ : std_logic;
SIGNAL \bloque_exceso|stop_ant~0_combout\ : std_logic;
SIGNAL \bloque_exceso|stop_ant~q\ : std_logic;
SIGNAL \bloque_exceso|process_0~1_combout\ : std_logic;
SIGNAL \bloque_exceso|pulso_stop~q\ : std_logic;
SIGNAL \start~input_o\ : std_logic;
SIGNAL \bloque_menos35|start_ant~0_combout\ : std_logic;
SIGNAL \reset~input_o\ : std_logic;
SIGNAL \bloque_menos35|start_ant~q\ : std_logic;
SIGNAL \bloque_menos35|pulso_start~combout\ : std_logic;
SIGNAL \bloque_menos35|stop_ant~0_combout\ : std_logic;
SIGNAL \bloque_menos35|stop_ant~q\ : std_logic;
SIGNAL \bloque_menos35|process_1~0_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[0]~32_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[0]~33\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[1]~34_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[1]~35\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[2]~36_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[2]~37\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[3]~38_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[3]~39\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[4]~40_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[4]~41\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[5]~42_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[5]~43\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[6]~44_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[6]~45\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[7]~46_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[7]~47\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[8]~48_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[8]~49\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[9]~50_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[9]~51\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[10]~52_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[10]~53\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[11]~54_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[11]~55\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[12]~56_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[12]~57\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[13]~58_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[13]~59\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[14]~60_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[14]~61\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[15]~62_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[15]~63\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[16]~64_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[16]~65\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[17]~66_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[17]~67\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[18]~68_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[18]~69\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[19]~70_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[19]~71\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[20]~72_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[20]~73\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[21]~74_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[21]~75\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[22]~76_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[22]~77\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[23]~78_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[23]~79\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[24]~80_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[24]~81\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[25]~82_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[25]~83\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[26]~84_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[26]~85\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[27]~86_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[27]~87\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[28]~88_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[28]~89\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[29]~90_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[29]~91\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[30]~92_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[30]~93\ : std_logic;
SIGNAL \bloque_menos35|u_clk|cuenta[31]~94_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|LessThan0~4_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|LessThan0~5_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|LessThan0~0_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|LessThan0~1_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|LessThan0~2_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|LessThan0~3_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|LessThan0~6_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|LessThan0~7_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|LessThan0~8_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|clk_aux~0_combout\ : std_logic;
SIGNAL \bloque_menos35|u_clk|clk_aux~q\ : std_logic;
SIGNAL \bloque_menos35|clck_ant~q\ : std_logic;
SIGNAL \bloque_menos35|Add0~7\ : std_logic;
SIGNAL \bloque_menos35|Add0~8_combout\ : std_logic;
SIGNAL \bloque_menos35|total_seg[4]~7_combout\ : std_logic;
SIGNAL \bloque_menos35|Equal0~0_combout\ : std_logic;
SIGNAL \bloque_menos35|Add0~9\ : std_logic;
SIGNAL \bloque_menos35|Add0~10_combout\ : std_logic;
SIGNAL \bloque_menos35|total_seg[5]~5_combout\ : std_logic;
SIGNAL \bloque_menos35|total_seg[5]~6_combout\ : std_logic;
SIGNAL \bloque_menos35|Equal0~1_combout\ : std_logic;
SIGNAL \bloque_menos35|limite35~3_combout\ : std_logic;
SIGNAL \bloque_menos35|contar~0_combout\ : std_logic;
SIGNAL \bloque_menos35|contar~q\ : std_logic;
SIGNAL \bloque_menos35|process_1~1_combout\ : std_logic;
SIGNAL \bloque_menos35|Add0~0_combout\ : std_logic;
SIGNAL \bloque_menos35|total_seg[0]~0_combout\ : std_logic;
SIGNAL \bloque_menos35|total_seg[0]~2_combout\ : std_logic;
SIGNAL \bloque_menos35|Add0~1\ : std_logic;
SIGNAL \bloque_menos35|Add0~3\ : std_logic;
SIGNAL \bloque_menos35|Add0~4_combout\ : std_logic;
SIGNAL \bloque_menos35|total_seg[4]~8_combout\ : std_logic;
SIGNAL \bloque_menos35|total_seg[2]~10_combout\ : std_logic;
SIGNAL \bloque_menos35|Add0~5\ : std_logic;
SIGNAL \bloque_menos35|Add0~6_combout\ : std_logic;
SIGNAL \bloque_menos35|total_seg[3]~9_combout\ : std_logic;
SIGNAL \bloque_menos35|LessThan2~1_combout\ : std_logic;
SIGNAL \bloque_menos35|total_seg[4]~1_combout\ : std_logic;
SIGNAL \bloque_menos35|Add0~2_combout\ : std_logic;
SIGNAL \bloque_menos35|total_seg[1]~3_combout\ : std_logic;
SIGNAL \bloque_menos35|total_seg[1]~4_combout\ : std_logic;
SIGNAL \bloque_menos35|LessThan2~0_combout\ : std_logic;
SIGNAL \bloque_menos35|limite35~2_combout\ : std_logic;
SIGNAL \bloque_menos35|limite35~q\ : std_logic;
SIGNAL \bloque_exceso|inicio_ant~feeder_combout\ : std_logic;
SIGNAL \bloque_exceso|inicio_ant~q\ : std_logic;
SIGNAL \bloque_exceso|process_0~0_combout\ : std_logic;
SIGNAL \bloque_exceso|pulso_inicio~q\ : std_logic;
SIGNAL \bloque_exceso|alarma_int~0_combout\ : std_logic;
SIGNAL \bloque_exceso|contando~q\ : std_logic;
SIGNAL \bloque_menos35|ledfelicitacion~0_combout\ : std_logic;
SIGNAL \bloque_menos35|ledfelicitacion~1_combout\ : std_logic;
SIGNAL \bloque_menos35|ledfelicitacion~q\ : std_logic;
SIGNAL \bloque_exceso|tiempo_extra[0]~7_combout\ : std_logic;
SIGNAL \bloque_exceso|process_2~0_combout\ : std_logic;
SIGNAL \bloque_exceso|tiempo_extra[6]~9_combout\ : std_logic;
SIGNAL \bloque_exceso|tiempo_extra[0]~8\ : std_logic;
SIGNAL \bloque_exceso|tiempo_extra[1]~10_combout\ : std_logic;
SIGNAL \bloque_exceso|tiempo_extra[1]~11\ : std_logic;
SIGNAL \bloque_exceso|tiempo_extra[2]~12_combout\ : std_logic;
SIGNAL \bloque_exceso|tiempo_extra[2]~13\ : std_logic;
SIGNAL \bloque_exceso|tiempo_extra[3]~14_combout\ : std_logic;
SIGNAL \bloque_exceso|tiempo_extra[3]~15\ : std_logic;
SIGNAL \bloque_exceso|tiempo_extra[4]~16_combout\ : std_logic;
SIGNAL \bloque_exceso|tiempo_extra[4]~17\ : std_logic;
SIGNAL \bloque_exceso|tiempo_extra[5]~18_combout\ : std_logic;
SIGNAL \bloque_exceso|tiempo_extra[5]~19\ : std_logic;
SIGNAL \bloque_exceso|tiempo_extra[6]~20_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[24]~39_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[24]~38_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[23]~40_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[23]~41_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[22]~43_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[22]~42_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[21]~45_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[21]~44_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[32]~46_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[32]~67_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[31]~47_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[31]~68_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[30]~69_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[30]~48_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[29]~50_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[29]~49_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[28]~52_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[28]~51_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[35]~53_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[35]~54_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[40]~55_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[40]~64_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[39]~65_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[39]~56_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[38]~66_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[38]~57_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~58_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~70_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~59_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~60_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9_cout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~11_cout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ : std_logic;
SIGNAL \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\ : std_logic;
SIGNAL \bloque_exceso|u_uni|Mux6~0_combout\ : std_logic;
SIGNAL \bloque_exceso|u_uni|Mux6~1_combout\ : std_logic;
SIGNAL \bloque_exceso|u_uni|Mux5~0_combout\ : std_logic;
SIGNAL \bloque_exceso|u_uni|Mux5~1_combout\ : std_logic;
SIGNAL \bloque_exceso|u_uni|Mux4~0_combout\ : std_logic;
SIGNAL \bloque_exceso|u_uni|Mux4~1_combout\ : std_logic;
SIGNAL \bloque_exceso|u_uni|Mux3~0_combout\ : std_logic;
SIGNAL \bloque_exceso|u_uni|Mux3~1_combout\ : std_logic;
SIGNAL \bloque_exceso|u_uni|Mux2~0_combout\ : std_logic;
SIGNAL \bloque_exceso|u_uni|Mux2~1_combout\ : std_logic;
SIGNAL \bloque_exceso|u_uni|Mux1~0_combout\ : std_logic;
SIGNAL \bloque_exceso|u_uni|Mux1~1_combout\ : std_logic;
SIGNAL \bloque_exceso|u_uni|Mux0~0_combout\ : std_logic;
SIGNAL \bloque_exceso|u_uni|Mux0~1_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[17]~28_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[17]~29_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[16]~31_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[16]~30_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[15]~32_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[15]~33_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[18]~27_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[18]~26_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[23]~34_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[23]~47_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[22]~48_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[22]~35_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[21]~36_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[21]~37_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[20]~39_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[20]~38_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[28]~46_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[28]~40_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[27]~41_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[27]~49_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[26]~42_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[26]~43_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[25]~44_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[25]~45_combout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1_cout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3_cout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5_cout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\ : std_logic;
SIGNAL \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ : std_logic;
SIGNAL \bloque_exceso|u_dec|Mux6~0_combout\ : std_logic;
SIGNAL \bloque_exceso|u_dec|Mux6~1_combout\ : std_logic;
SIGNAL \bloque_exceso|u_dec|Mux5~0_combout\ : std_logic;
SIGNAL \bloque_exceso|u_dec|Mux5~1_combout\ : std_logic;
SIGNAL \bloque_exceso|u_dec|Mux4~0_combout\ : std_logic;
SIGNAL \bloque_exceso|u_dec|Mux4~1_combout\ : std_logic;
SIGNAL \bloque_exceso|u_dec|Mux3~0_combout\ : std_logic;
SIGNAL \bloque_exceso|u_dec|Mux3~1_combout\ : std_logic;
SIGNAL \bloque_exceso|u_dec|Mux2~0_combout\ : std_logic;
SIGNAL \bloque_exceso|u_dec|Mux2~1_combout\ : std_logic;
SIGNAL \bloque_exceso|u_dec|Mux1~0_combout\ : std_logic;
SIGNAL \bloque_exceso|u_dec|Mux1~1_combout\ : std_logic;
SIGNAL \bloque_exceso|u_dec|Mux0~0_combout\ : std_logic;
SIGNAL \bloque_exceso|u_dec|Mux0~1_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[21]~24_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[21]~25_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[20]~27_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[20]~26_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[19]~28_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[19]~29_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[18]~30_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[18]~31_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[24]~33_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[24]~32_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[28]~42_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[28]~34_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[27]~35_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[27]~43_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~44_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~36_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~37_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~38_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9_cout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ : std_logic;
SIGNAL \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\ : std_logic;
SIGNAL \bloque_menos35|u_uni|Mux6~0_combout\ : std_logic;
SIGNAL \bloque_menos35|u_uni|Mux5~0_combout\ : std_logic;
SIGNAL \bloque_menos35|u_uni|Mux4~0_combout\ : std_logic;
SIGNAL \bloque_menos35|u_uni|Mux3~0_combout\ : std_logic;
SIGNAL \bloque_menos35|u_uni|Mux2~0_combout\ : std_logic;
SIGNAL \bloque_menos35|u_uni|Mux1~0_combout\ : std_logic;
SIGNAL \bloque_menos35|u_uni|Mux0~0_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[18]~17_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[18]~16_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[17]~18_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[17]~19_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[16]~21_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[16]~20_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[15]~23_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[15]~22_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[23]~24_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[23]~30_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[22]~31_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[22]~25_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[21]~27_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[21]~26_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[20]~28_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[20]~29_combout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1_cout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3_cout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5_cout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ : std_logic;
SIGNAL \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ : std_logic;
SIGNAL \bloque_menos35|u_dec|Mux6~0_combout\ : std_logic;
SIGNAL \bloque_menos35|u_dec|Mux5~0_combout\ : std_logic;
SIGNAL \bloque_menos35|u_dec|Mux4~0_combout\ : std_logic;
SIGNAL \bloque_menos35|u_dec|Mux3~0_combout\ : std_logic;
SIGNAL \bloque_menos35|u_dec|Mux2~0_combout\ : std_logic;
SIGNAL \bloque_menos35|u_dec|Mux1~0_combout\ : std_logic;
SIGNAL \bloque_menos35|u_dec|Mux0~0_combout\ : std_logic;
SIGNAL \bloque_exceso|tiempo_extra\ : std_logic_vector(6 DOWNTO 0);
SIGNAL \bloque_menos35|total_seg\ : std_logic_vector(5 DOWNTO 0);
SIGNAL \bloque_menos35|u_clk|cuenta\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\ : std_logic;
SIGNAL \bloque_menos35|u_dec|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \bloque_menos35|u_uni|ALT_INV_Mux0~0_combout\ : std_logic;

BEGIN

ww_clk <= clk;
ww_reset <= reset;
ww_start <= start;
ww_stop <= stop;
led_alarma <= ww_led_alarma;
ledfelicitacion <= ww_ledfelicitacion;
seguni_exceso <= ww_seguni_exceso;
segdec_exceso <= ww_segdec_exceso;
seguni_menos35 <= ww_seguni_menos35;
segdec_menos35 <= ww_segdec_menos35;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);
\bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\ <= NOT \bloque_menos35|u_clk|LessThan0~8_combout\;
\bloque_menos35|u_dec|ALT_INV_Mux0~0_combout\ <= NOT \bloque_menos35|u_dec|Mux0~0_combout\;
\bloque_menos35|u_uni|ALT_INV_Mux0~0_combout\ <= NOT \bloque_menos35|u_uni|Mux0~0_combout\;

-- Location: IOOBUF_X0_Y20_N9
\led_alarma~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_exceso|contando~q\,
	devoe => ww_devoe,
	o => \led_alarma~output_o\);

-- Location: IOOBUF_X0_Y20_N2
\ledfelicitacion~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_menos35|ledfelicitacion~q\,
	devoe => ww_devoe,
	o => \ledfelicitacion~output_o\);

-- Location: IOOBUF_X32_Y29_N30
\seguni_exceso[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_exceso|u_uni|Mux6~1_combout\,
	devoe => ww_devoe,
	o => \seguni_exceso[0]~output_o\);

-- Location: IOOBUF_X30_Y29_N30
\seguni_exceso[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_exceso|u_uni|Mux5~1_combout\,
	devoe => ww_devoe,
	o => \seguni_exceso[1]~output_o\);

-- Location: IOOBUF_X28_Y29_N2
\seguni_exceso[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_exceso|u_uni|Mux4~1_combout\,
	devoe => ww_devoe,
	o => \seguni_exceso[2]~output_o\);

-- Location: IOOBUF_X30_Y29_N2
\seguni_exceso[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_exceso|u_uni|Mux3~1_combout\,
	devoe => ww_devoe,
	o => \seguni_exceso[3]~output_o\);

-- Location: IOOBUF_X30_Y29_N16
\seguni_exceso[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_exceso|u_uni|Mux2~1_combout\,
	devoe => ww_devoe,
	o => \seguni_exceso[4]~output_o\);

-- Location: IOOBUF_X30_Y29_N23
\seguni_exceso[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_exceso|u_uni|Mux1~1_combout\,
	devoe => ww_devoe,
	o => \seguni_exceso[5]~output_o\);

-- Location: IOOBUF_X37_Y29_N2
\seguni_exceso[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_exceso|u_uni|Mux0~1_combout\,
	devoe => ww_devoe,
	o => \seguni_exceso[6]~output_o\);

-- Location: IOOBUF_X32_Y29_N23
\segdec_exceso[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_exceso|u_dec|Mux6~1_combout\,
	devoe => ww_devoe,
	o => \segdec_exceso[0]~output_o\);

-- Location: IOOBUF_X39_Y29_N16
\segdec_exceso[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_exceso|u_dec|Mux5~1_combout\,
	devoe => ww_devoe,
	o => \segdec_exceso[1]~output_o\);

-- Location: IOOBUF_X32_Y29_N9
\segdec_exceso[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_exceso|u_dec|Mux4~1_combout\,
	devoe => ww_devoe,
	o => \segdec_exceso[2]~output_o\);

-- Location: IOOBUF_X32_Y29_N2
\segdec_exceso[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_exceso|u_dec|Mux3~1_combout\,
	devoe => ww_devoe,
	o => \segdec_exceso[3]~output_o\);

-- Location: IOOBUF_X37_Y29_N23
\segdec_exceso[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_exceso|u_dec|Mux2~1_combout\,
	devoe => ww_devoe,
	o => \segdec_exceso[4]~output_o\);

-- Location: IOOBUF_X37_Y29_N30
\segdec_exceso[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_exceso|u_dec|Mux1~1_combout\,
	devoe => ww_devoe,
	o => \segdec_exceso[5]~output_o\);

-- Location: IOOBUF_X39_Y29_N30
\segdec_exceso[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_exceso|u_dec|Mux0~1_combout\,
	devoe => ww_devoe,
	o => \segdec_exceso[6]~output_o\);

-- Location: IOOBUF_X21_Y29_N23
\seguni_menos35[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_menos35|u_uni|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \seguni_menos35[0]~output_o\);

-- Location: IOOBUF_X21_Y29_N30
\seguni_menos35[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_menos35|u_uni|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \seguni_menos35[1]~output_o\);

-- Location: IOOBUF_X26_Y29_N2
\seguni_menos35[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_menos35|u_uni|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \seguni_menos35[2]~output_o\);

-- Location: IOOBUF_X28_Y29_N30
\seguni_menos35[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_menos35|u_uni|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \seguni_menos35[3]~output_o\);

-- Location: IOOBUF_X26_Y29_N9
\seguni_menos35[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_menos35|u_uni|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \seguni_menos35[4]~output_o\);

-- Location: IOOBUF_X28_Y29_N23
\seguni_menos35[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_menos35|u_uni|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \seguni_menos35[5]~output_o\);

-- Location: IOOBUF_X26_Y29_N16
\seguni_menos35[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_menos35|u_uni|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \seguni_menos35[6]~output_o\);

-- Location: IOOBUF_X21_Y29_N2
\segdec_menos35[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_menos35|u_dec|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \segdec_menos35[0]~output_o\);

-- Location: IOOBUF_X21_Y29_N9
\segdec_menos35[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_menos35|u_dec|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \segdec_menos35[1]~output_o\);

-- Location: IOOBUF_X23_Y29_N2
\segdec_menos35[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_menos35|u_dec|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \segdec_menos35[2]~output_o\);

-- Location: IOOBUF_X23_Y29_N23
\segdec_menos35[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_menos35|u_dec|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \segdec_menos35[3]~output_o\);

-- Location: IOOBUF_X23_Y29_N30
\segdec_menos35[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_menos35|u_dec|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \segdec_menos35[4]~output_o\);

-- Location: IOOBUF_X28_Y29_N16
\segdec_menos35[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_menos35|u_dec|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \segdec_menos35[5]~output_o\);

-- Location: IOOBUF_X26_Y29_N23
\segdec_menos35[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \bloque_menos35|u_dec|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \segdec_menos35[6]~output_o\);

-- Location: IOIBUF_X41_Y15_N1
\clk~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: CLKCTRL_G9
\clk~inputclkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk~inputclkctrl_outclk\);

-- Location: IOIBUF_X0_Y23_N15
\stop~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_stop,
	o => \stop~input_o\);

-- Location: LCCOMB_X31_Y26_N28
\bloque_exceso|stop_ant~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|stop_ant~0_combout\ = !\stop~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stop~input_o\,
	combout => \bloque_exceso|stop_ant~0_combout\);

-- Location: FF_X31_Y26_N29
\bloque_exceso|stop_ant\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_exceso|stop_ant~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_exceso|stop_ant~q\);

-- Location: LCCOMB_X31_Y26_N20
\bloque_exceso|process_0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|process_0~1_combout\ = (!\stop~input_o\ & !\bloque_exceso|stop_ant~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stop~input_o\,
	datad => \bloque_exceso|stop_ant~q\,
	combout => \bloque_exceso|process_0~1_combout\);

-- Location: FF_X31_Y26_N21
\bloque_exceso|pulso_stop\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_exceso|process_0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_exceso|pulso_stop~q\);

-- Location: IOIBUF_X0_Y23_N1
\start~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_start,
	o => \start~input_o\);

-- Location: LCCOMB_X31_Y26_N30
\bloque_menos35|start_ant~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|start_ant~0_combout\ = !\start~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \start~input_o\,
	combout => \bloque_menos35|start_ant~0_combout\);

-- Location: IOIBUF_X0_Y21_N8
\reset~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset,
	o => \reset~input_o\);

-- Location: FF_X31_Y26_N1
\bloque_menos35|start_ant\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \bloque_menos35|start_ant~0_combout\,
	clrn => \reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|start_ant~q\);

-- Location: LCCOMB_X31_Y26_N0
\bloque_menos35|pulso_start\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|pulso_start~combout\ = (\bloque_menos35|start_ant~q\) # (\start~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|start_ant~q\,
	datad => \start~input_o\,
	combout => \bloque_menos35|pulso_start~combout\);

-- Location: LCCOMB_X31_Y26_N12
\bloque_menos35|stop_ant~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|stop_ant~0_combout\ = !\stop~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \stop~input_o\,
	combout => \bloque_menos35|stop_ant~0_combout\);

-- Location: FF_X31_Y26_N13
\bloque_menos35|stop_ant\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|stop_ant~0_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|stop_ant~q\);

-- Location: LCCOMB_X31_Y26_N10
\bloque_menos35|process_1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|process_1~0_combout\ = (!\bloque_menos35|stop_ant~q\ & (\bloque_menos35|contar~q\ & !\stop~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|stop_ant~q\,
	datab => \bloque_menos35|contar~q\,
	datac => \stop~input_o\,
	combout => \bloque_menos35|process_1~0_combout\);

-- Location: LCCOMB_X32_Y20_N0
\bloque_menos35|u_clk|cuenta[0]~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[0]~32_combout\ = \bloque_menos35|u_clk|cuenta\(0) $ (VCC)
-- \bloque_menos35|u_clk|cuenta[0]~33\ = CARRY(\bloque_menos35|u_clk|cuenta\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(0),
	datad => VCC,
	combout => \bloque_menos35|u_clk|cuenta[0]~32_combout\,
	cout => \bloque_menos35|u_clk|cuenta[0]~33\);

-- Location: FF_X32_Y20_N1
\bloque_menos35|u_clk|cuenta[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[0]~32_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(0));

-- Location: LCCOMB_X32_Y20_N2
\bloque_menos35|u_clk|cuenta[1]~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[1]~34_combout\ = (\bloque_menos35|u_clk|cuenta\(1) & (!\bloque_menos35|u_clk|cuenta[0]~33\)) # (!\bloque_menos35|u_clk|cuenta\(1) & ((\bloque_menos35|u_clk|cuenta[0]~33\) # (GND)))
-- \bloque_menos35|u_clk|cuenta[1]~35\ = CARRY((!\bloque_menos35|u_clk|cuenta[0]~33\) # (!\bloque_menos35|u_clk|cuenta\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(1),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[0]~33\,
	combout => \bloque_menos35|u_clk|cuenta[1]~34_combout\,
	cout => \bloque_menos35|u_clk|cuenta[1]~35\);

-- Location: FF_X32_Y20_N3
\bloque_menos35|u_clk|cuenta[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[1]~34_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(1));

-- Location: LCCOMB_X32_Y20_N4
\bloque_menos35|u_clk|cuenta[2]~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[2]~36_combout\ = (\bloque_menos35|u_clk|cuenta\(2) & (\bloque_menos35|u_clk|cuenta[1]~35\ $ (GND))) # (!\bloque_menos35|u_clk|cuenta\(2) & (!\bloque_menos35|u_clk|cuenta[1]~35\ & VCC))
-- \bloque_menos35|u_clk|cuenta[2]~37\ = CARRY((\bloque_menos35|u_clk|cuenta\(2) & !\bloque_menos35|u_clk|cuenta[1]~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(2),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[1]~35\,
	combout => \bloque_menos35|u_clk|cuenta[2]~36_combout\,
	cout => \bloque_menos35|u_clk|cuenta[2]~37\);

-- Location: FF_X32_Y20_N5
\bloque_menos35|u_clk|cuenta[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[2]~36_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(2));

-- Location: LCCOMB_X32_Y20_N6
\bloque_menos35|u_clk|cuenta[3]~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[3]~38_combout\ = (\bloque_menos35|u_clk|cuenta\(3) & (!\bloque_menos35|u_clk|cuenta[2]~37\)) # (!\bloque_menos35|u_clk|cuenta\(3) & ((\bloque_menos35|u_clk|cuenta[2]~37\) # (GND)))
-- \bloque_menos35|u_clk|cuenta[3]~39\ = CARRY((!\bloque_menos35|u_clk|cuenta[2]~37\) # (!\bloque_menos35|u_clk|cuenta\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(3),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[2]~37\,
	combout => \bloque_menos35|u_clk|cuenta[3]~38_combout\,
	cout => \bloque_menos35|u_clk|cuenta[3]~39\);

-- Location: FF_X32_Y20_N7
\bloque_menos35|u_clk|cuenta[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[3]~38_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(3));

-- Location: LCCOMB_X32_Y20_N8
\bloque_menos35|u_clk|cuenta[4]~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[4]~40_combout\ = (\bloque_menos35|u_clk|cuenta\(4) & (\bloque_menos35|u_clk|cuenta[3]~39\ $ (GND))) # (!\bloque_menos35|u_clk|cuenta\(4) & (!\bloque_menos35|u_clk|cuenta[3]~39\ & VCC))
-- \bloque_menos35|u_clk|cuenta[4]~41\ = CARRY((\bloque_menos35|u_clk|cuenta\(4) & !\bloque_menos35|u_clk|cuenta[3]~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(4),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[3]~39\,
	combout => \bloque_menos35|u_clk|cuenta[4]~40_combout\,
	cout => \bloque_menos35|u_clk|cuenta[4]~41\);

-- Location: FF_X32_Y20_N9
\bloque_menos35|u_clk|cuenta[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[4]~40_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(4));

-- Location: LCCOMB_X32_Y20_N10
\bloque_menos35|u_clk|cuenta[5]~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[5]~42_combout\ = (\bloque_menos35|u_clk|cuenta\(5) & (!\bloque_menos35|u_clk|cuenta[4]~41\)) # (!\bloque_menos35|u_clk|cuenta\(5) & ((\bloque_menos35|u_clk|cuenta[4]~41\) # (GND)))
-- \bloque_menos35|u_clk|cuenta[5]~43\ = CARRY((!\bloque_menos35|u_clk|cuenta[4]~41\) # (!\bloque_menos35|u_clk|cuenta\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(5),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[4]~41\,
	combout => \bloque_menos35|u_clk|cuenta[5]~42_combout\,
	cout => \bloque_menos35|u_clk|cuenta[5]~43\);

-- Location: FF_X32_Y20_N11
\bloque_menos35|u_clk|cuenta[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[5]~42_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(5));

-- Location: LCCOMB_X32_Y20_N12
\bloque_menos35|u_clk|cuenta[6]~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[6]~44_combout\ = (\bloque_menos35|u_clk|cuenta\(6) & (\bloque_menos35|u_clk|cuenta[5]~43\ $ (GND))) # (!\bloque_menos35|u_clk|cuenta\(6) & (!\bloque_menos35|u_clk|cuenta[5]~43\ & VCC))
-- \bloque_menos35|u_clk|cuenta[6]~45\ = CARRY((\bloque_menos35|u_clk|cuenta\(6) & !\bloque_menos35|u_clk|cuenta[5]~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(6),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[5]~43\,
	combout => \bloque_menos35|u_clk|cuenta[6]~44_combout\,
	cout => \bloque_menos35|u_clk|cuenta[6]~45\);

-- Location: FF_X32_Y20_N13
\bloque_menos35|u_clk|cuenta[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[6]~44_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(6));

-- Location: LCCOMB_X32_Y20_N14
\bloque_menos35|u_clk|cuenta[7]~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[7]~46_combout\ = (\bloque_menos35|u_clk|cuenta\(7) & (!\bloque_menos35|u_clk|cuenta[6]~45\)) # (!\bloque_menos35|u_clk|cuenta\(7) & ((\bloque_menos35|u_clk|cuenta[6]~45\) # (GND)))
-- \bloque_menos35|u_clk|cuenta[7]~47\ = CARRY((!\bloque_menos35|u_clk|cuenta[6]~45\) # (!\bloque_menos35|u_clk|cuenta\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(7),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[6]~45\,
	combout => \bloque_menos35|u_clk|cuenta[7]~46_combout\,
	cout => \bloque_menos35|u_clk|cuenta[7]~47\);

-- Location: FF_X32_Y20_N15
\bloque_menos35|u_clk|cuenta[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[7]~46_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(7));

-- Location: LCCOMB_X32_Y20_N16
\bloque_menos35|u_clk|cuenta[8]~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[8]~48_combout\ = (\bloque_menos35|u_clk|cuenta\(8) & (\bloque_menos35|u_clk|cuenta[7]~47\ $ (GND))) # (!\bloque_menos35|u_clk|cuenta\(8) & (!\bloque_menos35|u_clk|cuenta[7]~47\ & VCC))
-- \bloque_menos35|u_clk|cuenta[8]~49\ = CARRY((\bloque_menos35|u_clk|cuenta\(8) & !\bloque_menos35|u_clk|cuenta[7]~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(8),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[7]~47\,
	combout => \bloque_menos35|u_clk|cuenta[8]~48_combout\,
	cout => \bloque_menos35|u_clk|cuenta[8]~49\);

-- Location: FF_X32_Y20_N17
\bloque_menos35|u_clk|cuenta[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[8]~48_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(8));

-- Location: LCCOMB_X32_Y20_N18
\bloque_menos35|u_clk|cuenta[9]~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[9]~50_combout\ = (\bloque_menos35|u_clk|cuenta\(9) & (!\bloque_menos35|u_clk|cuenta[8]~49\)) # (!\bloque_menos35|u_clk|cuenta\(9) & ((\bloque_menos35|u_clk|cuenta[8]~49\) # (GND)))
-- \bloque_menos35|u_clk|cuenta[9]~51\ = CARRY((!\bloque_menos35|u_clk|cuenta[8]~49\) # (!\bloque_menos35|u_clk|cuenta\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(9),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[8]~49\,
	combout => \bloque_menos35|u_clk|cuenta[9]~50_combout\,
	cout => \bloque_menos35|u_clk|cuenta[9]~51\);

-- Location: FF_X32_Y20_N19
\bloque_menos35|u_clk|cuenta[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[9]~50_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(9));

-- Location: LCCOMB_X32_Y20_N20
\bloque_menos35|u_clk|cuenta[10]~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[10]~52_combout\ = (\bloque_menos35|u_clk|cuenta\(10) & (\bloque_menos35|u_clk|cuenta[9]~51\ $ (GND))) # (!\bloque_menos35|u_clk|cuenta\(10) & (!\bloque_menos35|u_clk|cuenta[9]~51\ & VCC))
-- \bloque_menos35|u_clk|cuenta[10]~53\ = CARRY((\bloque_menos35|u_clk|cuenta\(10) & !\bloque_menos35|u_clk|cuenta[9]~51\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(10),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[9]~51\,
	combout => \bloque_menos35|u_clk|cuenta[10]~52_combout\,
	cout => \bloque_menos35|u_clk|cuenta[10]~53\);

-- Location: FF_X32_Y20_N21
\bloque_menos35|u_clk|cuenta[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[10]~52_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(10));

-- Location: LCCOMB_X32_Y20_N22
\bloque_menos35|u_clk|cuenta[11]~54\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[11]~54_combout\ = (\bloque_menos35|u_clk|cuenta\(11) & (!\bloque_menos35|u_clk|cuenta[10]~53\)) # (!\bloque_menos35|u_clk|cuenta\(11) & ((\bloque_menos35|u_clk|cuenta[10]~53\) # (GND)))
-- \bloque_menos35|u_clk|cuenta[11]~55\ = CARRY((!\bloque_menos35|u_clk|cuenta[10]~53\) # (!\bloque_menos35|u_clk|cuenta\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(11),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[10]~53\,
	combout => \bloque_menos35|u_clk|cuenta[11]~54_combout\,
	cout => \bloque_menos35|u_clk|cuenta[11]~55\);

-- Location: FF_X32_Y20_N23
\bloque_menos35|u_clk|cuenta[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[11]~54_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(11));

-- Location: LCCOMB_X32_Y20_N24
\bloque_menos35|u_clk|cuenta[12]~56\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[12]~56_combout\ = (\bloque_menos35|u_clk|cuenta\(12) & (\bloque_menos35|u_clk|cuenta[11]~55\ $ (GND))) # (!\bloque_menos35|u_clk|cuenta\(12) & (!\bloque_menos35|u_clk|cuenta[11]~55\ & VCC))
-- \bloque_menos35|u_clk|cuenta[12]~57\ = CARRY((\bloque_menos35|u_clk|cuenta\(12) & !\bloque_menos35|u_clk|cuenta[11]~55\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(12),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[11]~55\,
	combout => \bloque_menos35|u_clk|cuenta[12]~56_combout\,
	cout => \bloque_menos35|u_clk|cuenta[12]~57\);

-- Location: FF_X32_Y20_N25
\bloque_menos35|u_clk|cuenta[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[12]~56_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(12));

-- Location: LCCOMB_X32_Y20_N26
\bloque_menos35|u_clk|cuenta[13]~58\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[13]~58_combout\ = (\bloque_menos35|u_clk|cuenta\(13) & (!\bloque_menos35|u_clk|cuenta[12]~57\)) # (!\bloque_menos35|u_clk|cuenta\(13) & ((\bloque_menos35|u_clk|cuenta[12]~57\) # (GND)))
-- \bloque_menos35|u_clk|cuenta[13]~59\ = CARRY((!\bloque_menos35|u_clk|cuenta[12]~57\) # (!\bloque_menos35|u_clk|cuenta\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(13),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[12]~57\,
	combout => \bloque_menos35|u_clk|cuenta[13]~58_combout\,
	cout => \bloque_menos35|u_clk|cuenta[13]~59\);

-- Location: FF_X32_Y20_N27
\bloque_menos35|u_clk|cuenta[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[13]~58_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(13));

-- Location: LCCOMB_X32_Y20_N28
\bloque_menos35|u_clk|cuenta[14]~60\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[14]~60_combout\ = (\bloque_menos35|u_clk|cuenta\(14) & (\bloque_menos35|u_clk|cuenta[13]~59\ $ (GND))) # (!\bloque_menos35|u_clk|cuenta\(14) & (!\bloque_menos35|u_clk|cuenta[13]~59\ & VCC))
-- \bloque_menos35|u_clk|cuenta[14]~61\ = CARRY((\bloque_menos35|u_clk|cuenta\(14) & !\bloque_menos35|u_clk|cuenta[13]~59\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(14),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[13]~59\,
	combout => \bloque_menos35|u_clk|cuenta[14]~60_combout\,
	cout => \bloque_menos35|u_clk|cuenta[14]~61\);

-- Location: FF_X32_Y20_N29
\bloque_menos35|u_clk|cuenta[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[14]~60_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(14));

-- Location: LCCOMB_X32_Y20_N30
\bloque_menos35|u_clk|cuenta[15]~62\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[15]~62_combout\ = (\bloque_menos35|u_clk|cuenta\(15) & (!\bloque_menos35|u_clk|cuenta[14]~61\)) # (!\bloque_menos35|u_clk|cuenta\(15) & ((\bloque_menos35|u_clk|cuenta[14]~61\) # (GND)))
-- \bloque_menos35|u_clk|cuenta[15]~63\ = CARRY((!\bloque_menos35|u_clk|cuenta[14]~61\) # (!\bloque_menos35|u_clk|cuenta\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(15),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[14]~61\,
	combout => \bloque_menos35|u_clk|cuenta[15]~62_combout\,
	cout => \bloque_menos35|u_clk|cuenta[15]~63\);

-- Location: FF_X32_Y20_N31
\bloque_menos35|u_clk|cuenta[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[15]~62_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(15));

-- Location: LCCOMB_X32_Y19_N0
\bloque_menos35|u_clk|cuenta[16]~64\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[16]~64_combout\ = (\bloque_menos35|u_clk|cuenta\(16) & (\bloque_menos35|u_clk|cuenta[15]~63\ $ (GND))) # (!\bloque_menos35|u_clk|cuenta\(16) & (!\bloque_menos35|u_clk|cuenta[15]~63\ & VCC))
-- \bloque_menos35|u_clk|cuenta[16]~65\ = CARRY((\bloque_menos35|u_clk|cuenta\(16) & !\bloque_menos35|u_clk|cuenta[15]~63\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(16),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[15]~63\,
	combout => \bloque_menos35|u_clk|cuenta[16]~64_combout\,
	cout => \bloque_menos35|u_clk|cuenta[16]~65\);

-- Location: FF_X32_Y19_N1
\bloque_menos35|u_clk|cuenta[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[16]~64_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(16));

-- Location: LCCOMB_X32_Y19_N2
\bloque_menos35|u_clk|cuenta[17]~66\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[17]~66_combout\ = (\bloque_menos35|u_clk|cuenta\(17) & (!\bloque_menos35|u_clk|cuenta[16]~65\)) # (!\bloque_menos35|u_clk|cuenta\(17) & ((\bloque_menos35|u_clk|cuenta[16]~65\) # (GND)))
-- \bloque_menos35|u_clk|cuenta[17]~67\ = CARRY((!\bloque_menos35|u_clk|cuenta[16]~65\) # (!\bloque_menos35|u_clk|cuenta\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(17),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[16]~65\,
	combout => \bloque_menos35|u_clk|cuenta[17]~66_combout\,
	cout => \bloque_menos35|u_clk|cuenta[17]~67\);

-- Location: FF_X32_Y19_N3
\bloque_menos35|u_clk|cuenta[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[17]~66_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(17));

-- Location: LCCOMB_X32_Y19_N4
\bloque_menos35|u_clk|cuenta[18]~68\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[18]~68_combout\ = (\bloque_menos35|u_clk|cuenta\(18) & (\bloque_menos35|u_clk|cuenta[17]~67\ $ (GND))) # (!\bloque_menos35|u_clk|cuenta\(18) & (!\bloque_menos35|u_clk|cuenta[17]~67\ & VCC))
-- \bloque_menos35|u_clk|cuenta[18]~69\ = CARRY((\bloque_menos35|u_clk|cuenta\(18) & !\bloque_menos35|u_clk|cuenta[17]~67\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(18),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[17]~67\,
	combout => \bloque_menos35|u_clk|cuenta[18]~68_combout\,
	cout => \bloque_menos35|u_clk|cuenta[18]~69\);

-- Location: FF_X32_Y19_N5
\bloque_menos35|u_clk|cuenta[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[18]~68_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(18));

-- Location: LCCOMB_X32_Y19_N6
\bloque_menos35|u_clk|cuenta[19]~70\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[19]~70_combout\ = (\bloque_menos35|u_clk|cuenta\(19) & (!\bloque_menos35|u_clk|cuenta[18]~69\)) # (!\bloque_menos35|u_clk|cuenta\(19) & ((\bloque_menos35|u_clk|cuenta[18]~69\) # (GND)))
-- \bloque_menos35|u_clk|cuenta[19]~71\ = CARRY((!\bloque_menos35|u_clk|cuenta[18]~69\) # (!\bloque_menos35|u_clk|cuenta\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(19),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[18]~69\,
	combout => \bloque_menos35|u_clk|cuenta[19]~70_combout\,
	cout => \bloque_menos35|u_clk|cuenta[19]~71\);

-- Location: FF_X32_Y19_N7
\bloque_menos35|u_clk|cuenta[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[19]~70_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(19));

-- Location: LCCOMB_X32_Y19_N8
\bloque_menos35|u_clk|cuenta[20]~72\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[20]~72_combout\ = (\bloque_menos35|u_clk|cuenta\(20) & (\bloque_menos35|u_clk|cuenta[19]~71\ $ (GND))) # (!\bloque_menos35|u_clk|cuenta\(20) & (!\bloque_menos35|u_clk|cuenta[19]~71\ & VCC))
-- \bloque_menos35|u_clk|cuenta[20]~73\ = CARRY((\bloque_menos35|u_clk|cuenta\(20) & !\bloque_menos35|u_clk|cuenta[19]~71\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(20),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[19]~71\,
	combout => \bloque_menos35|u_clk|cuenta[20]~72_combout\,
	cout => \bloque_menos35|u_clk|cuenta[20]~73\);

-- Location: FF_X32_Y19_N9
\bloque_menos35|u_clk|cuenta[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[20]~72_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(20));

-- Location: LCCOMB_X32_Y19_N10
\bloque_menos35|u_clk|cuenta[21]~74\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[21]~74_combout\ = (\bloque_menos35|u_clk|cuenta\(21) & (!\bloque_menos35|u_clk|cuenta[20]~73\)) # (!\bloque_menos35|u_clk|cuenta\(21) & ((\bloque_menos35|u_clk|cuenta[20]~73\) # (GND)))
-- \bloque_menos35|u_clk|cuenta[21]~75\ = CARRY((!\bloque_menos35|u_clk|cuenta[20]~73\) # (!\bloque_menos35|u_clk|cuenta\(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(21),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[20]~73\,
	combout => \bloque_menos35|u_clk|cuenta[21]~74_combout\,
	cout => \bloque_menos35|u_clk|cuenta[21]~75\);

-- Location: FF_X32_Y19_N11
\bloque_menos35|u_clk|cuenta[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[21]~74_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(21));

-- Location: LCCOMB_X32_Y19_N12
\bloque_menos35|u_clk|cuenta[22]~76\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[22]~76_combout\ = (\bloque_menos35|u_clk|cuenta\(22) & (\bloque_menos35|u_clk|cuenta[21]~75\ $ (GND))) # (!\bloque_menos35|u_clk|cuenta\(22) & (!\bloque_menos35|u_clk|cuenta[21]~75\ & VCC))
-- \bloque_menos35|u_clk|cuenta[22]~77\ = CARRY((\bloque_menos35|u_clk|cuenta\(22) & !\bloque_menos35|u_clk|cuenta[21]~75\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(22),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[21]~75\,
	combout => \bloque_menos35|u_clk|cuenta[22]~76_combout\,
	cout => \bloque_menos35|u_clk|cuenta[22]~77\);

-- Location: FF_X32_Y19_N13
\bloque_menos35|u_clk|cuenta[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[22]~76_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(22));

-- Location: LCCOMB_X32_Y19_N14
\bloque_menos35|u_clk|cuenta[23]~78\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[23]~78_combout\ = (\bloque_menos35|u_clk|cuenta\(23) & (!\bloque_menos35|u_clk|cuenta[22]~77\)) # (!\bloque_menos35|u_clk|cuenta\(23) & ((\bloque_menos35|u_clk|cuenta[22]~77\) # (GND)))
-- \bloque_menos35|u_clk|cuenta[23]~79\ = CARRY((!\bloque_menos35|u_clk|cuenta[22]~77\) # (!\bloque_menos35|u_clk|cuenta\(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(23),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[22]~77\,
	combout => \bloque_menos35|u_clk|cuenta[23]~78_combout\,
	cout => \bloque_menos35|u_clk|cuenta[23]~79\);

-- Location: FF_X32_Y19_N15
\bloque_menos35|u_clk|cuenta[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[23]~78_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(23));

-- Location: LCCOMB_X32_Y19_N16
\bloque_menos35|u_clk|cuenta[24]~80\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[24]~80_combout\ = (\bloque_menos35|u_clk|cuenta\(24) & (\bloque_menos35|u_clk|cuenta[23]~79\ $ (GND))) # (!\bloque_menos35|u_clk|cuenta\(24) & (!\bloque_menos35|u_clk|cuenta[23]~79\ & VCC))
-- \bloque_menos35|u_clk|cuenta[24]~81\ = CARRY((\bloque_menos35|u_clk|cuenta\(24) & !\bloque_menos35|u_clk|cuenta[23]~79\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(24),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[23]~79\,
	combout => \bloque_menos35|u_clk|cuenta[24]~80_combout\,
	cout => \bloque_menos35|u_clk|cuenta[24]~81\);

-- Location: FF_X32_Y19_N17
\bloque_menos35|u_clk|cuenta[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[24]~80_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(24));

-- Location: LCCOMB_X32_Y19_N18
\bloque_menos35|u_clk|cuenta[25]~82\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[25]~82_combout\ = (\bloque_menos35|u_clk|cuenta\(25) & (!\bloque_menos35|u_clk|cuenta[24]~81\)) # (!\bloque_menos35|u_clk|cuenta\(25) & ((\bloque_menos35|u_clk|cuenta[24]~81\) # (GND)))
-- \bloque_menos35|u_clk|cuenta[25]~83\ = CARRY((!\bloque_menos35|u_clk|cuenta[24]~81\) # (!\bloque_menos35|u_clk|cuenta\(25)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(25),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[24]~81\,
	combout => \bloque_menos35|u_clk|cuenta[25]~82_combout\,
	cout => \bloque_menos35|u_clk|cuenta[25]~83\);

-- Location: FF_X32_Y19_N19
\bloque_menos35|u_clk|cuenta[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[25]~82_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(25));

-- Location: LCCOMB_X32_Y19_N20
\bloque_menos35|u_clk|cuenta[26]~84\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[26]~84_combout\ = (\bloque_menos35|u_clk|cuenta\(26) & (\bloque_menos35|u_clk|cuenta[25]~83\ $ (GND))) # (!\bloque_menos35|u_clk|cuenta\(26) & (!\bloque_menos35|u_clk|cuenta[25]~83\ & VCC))
-- \bloque_menos35|u_clk|cuenta[26]~85\ = CARRY((\bloque_menos35|u_clk|cuenta\(26) & !\bloque_menos35|u_clk|cuenta[25]~83\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(26),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[25]~83\,
	combout => \bloque_menos35|u_clk|cuenta[26]~84_combout\,
	cout => \bloque_menos35|u_clk|cuenta[26]~85\);

-- Location: FF_X32_Y19_N21
\bloque_menos35|u_clk|cuenta[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[26]~84_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(26));

-- Location: LCCOMB_X32_Y19_N22
\bloque_menos35|u_clk|cuenta[27]~86\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[27]~86_combout\ = (\bloque_menos35|u_clk|cuenta\(27) & (!\bloque_menos35|u_clk|cuenta[26]~85\)) # (!\bloque_menos35|u_clk|cuenta\(27) & ((\bloque_menos35|u_clk|cuenta[26]~85\) # (GND)))
-- \bloque_menos35|u_clk|cuenta[27]~87\ = CARRY((!\bloque_menos35|u_clk|cuenta[26]~85\) # (!\bloque_menos35|u_clk|cuenta\(27)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(27),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[26]~85\,
	combout => \bloque_menos35|u_clk|cuenta[27]~86_combout\,
	cout => \bloque_menos35|u_clk|cuenta[27]~87\);

-- Location: FF_X32_Y19_N23
\bloque_menos35|u_clk|cuenta[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[27]~86_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(27));

-- Location: LCCOMB_X32_Y19_N24
\bloque_menos35|u_clk|cuenta[28]~88\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[28]~88_combout\ = (\bloque_menos35|u_clk|cuenta\(28) & (\bloque_menos35|u_clk|cuenta[27]~87\ $ (GND))) # (!\bloque_menos35|u_clk|cuenta\(28) & (!\bloque_menos35|u_clk|cuenta[27]~87\ & VCC))
-- \bloque_menos35|u_clk|cuenta[28]~89\ = CARRY((\bloque_menos35|u_clk|cuenta\(28) & !\bloque_menos35|u_clk|cuenta[27]~87\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(28),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[27]~87\,
	combout => \bloque_menos35|u_clk|cuenta[28]~88_combout\,
	cout => \bloque_menos35|u_clk|cuenta[28]~89\);

-- Location: FF_X32_Y19_N25
\bloque_menos35|u_clk|cuenta[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[28]~88_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(28));

-- Location: LCCOMB_X32_Y19_N26
\bloque_menos35|u_clk|cuenta[29]~90\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[29]~90_combout\ = (\bloque_menos35|u_clk|cuenta\(29) & (!\bloque_menos35|u_clk|cuenta[28]~89\)) # (!\bloque_menos35|u_clk|cuenta\(29) & ((\bloque_menos35|u_clk|cuenta[28]~89\) # (GND)))
-- \bloque_menos35|u_clk|cuenta[29]~91\ = CARRY((!\bloque_menos35|u_clk|cuenta[28]~89\) # (!\bloque_menos35|u_clk|cuenta\(29)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(29),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[28]~89\,
	combout => \bloque_menos35|u_clk|cuenta[29]~90_combout\,
	cout => \bloque_menos35|u_clk|cuenta[29]~91\);

-- Location: FF_X32_Y19_N27
\bloque_menos35|u_clk|cuenta[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[29]~90_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(29));

-- Location: LCCOMB_X32_Y19_N28
\bloque_menos35|u_clk|cuenta[30]~92\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[30]~92_combout\ = (\bloque_menos35|u_clk|cuenta\(30) & (\bloque_menos35|u_clk|cuenta[29]~91\ $ (GND))) # (!\bloque_menos35|u_clk|cuenta\(30) & (!\bloque_menos35|u_clk|cuenta[29]~91\ & VCC))
-- \bloque_menos35|u_clk|cuenta[30]~93\ = CARRY((\bloque_menos35|u_clk|cuenta\(30) & !\bloque_menos35|u_clk|cuenta[29]~91\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(30),
	datad => VCC,
	cin => \bloque_menos35|u_clk|cuenta[29]~91\,
	combout => \bloque_menos35|u_clk|cuenta[30]~92_combout\,
	cout => \bloque_menos35|u_clk|cuenta[30]~93\);

-- Location: FF_X32_Y19_N29
\bloque_menos35|u_clk|cuenta[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[30]~92_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(30));

-- Location: LCCOMB_X32_Y19_N30
\bloque_menos35|u_clk|cuenta[31]~94\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|cuenta[31]~94_combout\ = \bloque_menos35|u_clk|cuenta\(31) $ (\bloque_menos35|u_clk|cuenta[30]~93\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(31),
	cin => \bloque_menos35|u_clk|cuenta[30]~93\,
	combout => \bloque_menos35|u_clk|cuenta[31]~94_combout\);

-- Location: FF_X32_Y19_N31
\bloque_menos35|u_clk|cuenta[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|cuenta[31]~94_combout\,
	sclr => \bloque_menos35|u_clk|ALT_INV_LessThan0~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|cuenta\(31));

-- Location: LCCOMB_X31_Y20_N6
\bloque_menos35|u_clk|LessThan0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|LessThan0~4_combout\ = (((!\bloque_menos35|u_clk|cuenta\(22)) # (!\bloque_menos35|u_clk|cuenta\(20))) # (!\bloque_menos35|u_clk|cuenta\(21))) # (!\bloque_menos35|u_clk|cuenta\(19))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(19),
	datab => \bloque_menos35|u_clk|cuenta\(21),
	datac => \bloque_menos35|u_clk|cuenta\(20),
	datad => \bloque_menos35|u_clk|cuenta\(22),
	combout => \bloque_menos35|u_clk|LessThan0~4_combout\);

-- Location: LCCOMB_X31_Y20_N4
\bloque_menos35|u_clk|LessThan0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|LessThan0~5_combout\ = ((\bloque_menos35|u_clk|LessThan0~4_combout\) # (!\bloque_menos35|u_clk|cuenta\(23))) # (!\bloque_menos35|u_clk|cuenta\(25))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(25),
	datac => \bloque_menos35|u_clk|cuenta\(23),
	datad => \bloque_menos35|u_clk|LessThan0~4_combout\,
	combout => \bloque_menos35|u_clk|LessThan0~5_combout\);

-- Location: LCCOMB_X31_Y20_N26
\bloque_menos35|u_clk|LessThan0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|LessThan0~0_combout\ = (((!\bloque_menos35|u_clk|cuenta\(15)) # (!\bloque_menos35|u_clk|cuenta\(12))) # (!\bloque_menos35|u_clk|cuenta\(14))) # (!\bloque_menos35|u_clk|cuenta\(13))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(13),
	datab => \bloque_menos35|u_clk|cuenta\(14),
	datac => \bloque_menos35|u_clk|cuenta\(12),
	datad => \bloque_menos35|u_clk|cuenta\(15),
	combout => \bloque_menos35|u_clk|LessThan0~0_combout\);

-- Location: LCCOMB_X31_Y20_N20
\bloque_menos35|u_clk|LessThan0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|LessThan0~1_combout\ = (!\bloque_menos35|u_clk|cuenta\(10) & (!\bloque_menos35|u_clk|cuenta\(8) & (!\bloque_menos35|u_clk|cuenta\(7) & !\bloque_menos35|u_clk|cuenta\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(10),
	datab => \bloque_menos35|u_clk|cuenta\(8),
	datac => \bloque_menos35|u_clk|cuenta\(7),
	datad => \bloque_menos35|u_clk|cuenta\(9),
	combout => \bloque_menos35|u_clk|LessThan0~1_combout\);

-- Location: LCCOMB_X31_Y20_N18
\bloque_menos35|u_clk|LessThan0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|LessThan0~2_combout\ = (\bloque_menos35|u_clk|LessThan0~0_combout\) # ((!\bloque_menos35|u_clk|cuenta\(11) & \bloque_menos35|u_clk|LessThan0~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|u_clk|cuenta\(11),
	datac => \bloque_menos35|u_clk|LessThan0~0_combout\,
	datad => \bloque_menos35|u_clk|LessThan0~1_combout\,
	combout => \bloque_menos35|u_clk|LessThan0~2_combout\);

-- Location: LCCOMB_X31_Y20_N8
\bloque_menos35|u_clk|LessThan0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|LessThan0~3_combout\ = (!\bloque_menos35|u_clk|cuenta\(18) & (((!\bloque_menos35|u_clk|cuenta\(16) & \bloque_menos35|u_clk|LessThan0~2_combout\)) # (!\bloque_menos35|u_clk|cuenta\(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011100000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(17),
	datab => \bloque_menos35|u_clk|cuenta\(16),
	datac => \bloque_menos35|u_clk|cuenta\(18),
	datad => \bloque_menos35|u_clk|LessThan0~2_combout\,
	combout => \bloque_menos35|u_clk|LessThan0~3_combout\);

-- Location: LCCOMB_X31_Y20_N10
\bloque_menos35|u_clk|LessThan0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|LessThan0~6_combout\ = (!\bloque_menos35|u_clk|cuenta\(29) & (!\bloque_menos35|u_clk|cuenta\(30) & ((!\bloque_menos35|u_clk|cuenta\(25)) # (!\bloque_menos35|u_clk|cuenta\(24)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(24),
	datab => \bloque_menos35|u_clk|cuenta\(29),
	datac => \bloque_menos35|u_clk|cuenta\(30),
	datad => \bloque_menos35|u_clk|cuenta\(25),
	combout => \bloque_menos35|u_clk|LessThan0~6_combout\);

-- Location: LCCOMB_X31_Y20_N12
\bloque_menos35|u_clk|LessThan0~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|LessThan0~7_combout\ = (!\bloque_menos35|u_clk|cuenta\(27) & (!\bloque_menos35|u_clk|cuenta\(28) & (!\bloque_menos35|u_clk|cuenta\(26) & \bloque_menos35|u_clk|LessThan0~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(27),
	datab => \bloque_menos35|u_clk|cuenta\(28),
	datac => \bloque_menos35|u_clk|cuenta\(26),
	datad => \bloque_menos35|u_clk|LessThan0~6_combout\,
	combout => \bloque_menos35|u_clk|LessThan0~7_combout\);

-- Location: LCCOMB_X31_Y20_N30
\bloque_menos35|u_clk|LessThan0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|LessThan0~8_combout\ = (\bloque_menos35|u_clk|cuenta\(31)) # ((\bloque_menos35|u_clk|LessThan0~7_combout\ & ((\bloque_menos35|u_clk|LessThan0~5_combout\) # (\bloque_menos35|u_clk|LessThan0~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|u_clk|cuenta\(31),
	datab => \bloque_menos35|u_clk|LessThan0~5_combout\,
	datac => \bloque_menos35|u_clk|LessThan0~3_combout\,
	datad => \bloque_menos35|u_clk|LessThan0~7_combout\,
	combout => \bloque_menos35|u_clk|LessThan0~8_combout\);

-- Location: LCCOMB_X31_Y20_N24
\bloque_menos35|u_clk|clk_aux~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_clk|clk_aux~0_combout\ = \bloque_menos35|u_clk|clk_aux~q\ $ (!\bloque_menos35|u_clk|LessThan0~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|u_clk|clk_aux~q\,
	datad => \bloque_menos35|u_clk|LessThan0~8_combout\,
	combout => \bloque_menos35|u_clk|clk_aux~0_combout\);

-- Location: FF_X31_Y20_N25
\bloque_menos35|u_clk|clk_aux\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|u_clk|clk_aux~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|u_clk|clk_aux~q\);

-- Location: FF_X32_Y26_N21
\bloque_menos35|clck_ant\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \bloque_menos35|u_clk|clk_aux~q\,
	clrn => \reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|clck_ant~q\);

-- Location: LCCOMB_X33_Y26_N22
\bloque_menos35|Add0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Add0~6_combout\ = (\bloque_menos35|total_seg\(3) & (!\bloque_menos35|Add0~5\)) # (!\bloque_menos35|total_seg\(3) & ((\bloque_menos35|Add0~5\) # (GND)))
-- \bloque_menos35|Add0~7\ = CARRY((!\bloque_menos35|Add0~5\) # (!\bloque_menos35|total_seg\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|total_seg\(3),
	datad => VCC,
	cin => \bloque_menos35|Add0~5\,
	combout => \bloque_menos35|Add0~6_combout\,
	cout => \bloque_menos35|Add0~7\);

-- Location: LCCOMB_X33_Y26_N24
\bloque_menos35|Add0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Add0~8_combout\ = (\bloque_menos35|total_seg\(4) & (\bloque_menos35|Add0~7\ $ (GND))) # (!\bloque_menos35|total_seg\(4) & (!\bloque_menos35|Add0~7\ & VCC))
-- \bloque_menos35|Add0~9\ = CARRY((\bloque_menos35|total_seg\(4) & !\bloque_menos35|Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|total_seg\(4),
	datad => VCC,
	cin => \bloque_menos35|Add0~7\,
	combout => \bloque_menos35|Add0~8_combout\,
	cout => \bloque_menos35|Add0~9\);

-- Location: LCCOMB_X33_Y26_N30
\bloque_menos35|total_seg[4]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|total_seg[4]~7_combout\ = (\bloque_menos35|total_seg[4]~1_combout\ & (((\bloque_menos35|Add0~8_combout\)))) # (!\bloque_menos35|total_seg[4]~1_combout\ & (\bloque_menos35|pulso_start~combout\ & ((\bloque_menos35|total_seg\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|pulso_start~combout\,
	datab => \bloque_menos35|Add0~8_combout\,
	datac => \bloque_menos35|total_seg\(4),
	datad => \bloque_menos35|total_seg[4]~1_combout\,
	combout => \bloque_menos35|total_seg[4]~7_combout\);

-- Location: FF_X33_Y26_N31
\bloque_menos35|total_seg[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|total_seg[4]~7_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|total_seg\(4));

-- Location: LCCOMB_X32_Y26_N8
\bloque_menos35|Equal0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Equal0~0_combout\ = (!\bloque_menos35|total_seg\(3) & (!\bloque_menos35|total_seg\(4) & !\bloque_menos35|total_seg\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|total_seg\(3),
	datac => \bloque_menos35|total_seg\(4),
	datad => \bloque_menos35|total_seg\(2),
	combout => \bloque_menos35|Equal0~0_combout\);

-- Location: LCCOMB_X33_Y26_N26
\bloque_menos35|Add0~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Add0~10_combout\ = \bloque_menos35|Add0~9\ $ (\bloque_menos35|total_seg\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \bloque_menos35|total_seg\(5),
	cin => \bloque_menos35|Add0~9\,
	combout => \bloque_menos35|Add0~10_combout\);

-- Location: LCCOMB_X32_Y26_N30
\bloque_menos35|total_seg[5]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|total_seg[5]~5_combout\ = (\bloque_menos35|process_1~1_combout\ & (\bloque_menos35|LessThan2~1_combout\ & ((\bloque_menos35|pulso_start~combout\) # (\bloque_menos35|Equal0~1_combout\)))) # (!\bloque_menos35|process_1~1_combout\ & 
-- (\bloque_menos35|pulso_start~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101010001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|pulso_start~combout\,
	datab => \bloque_menos35|LessThan2~1_combout\,
	datac => \bloque_menos35|process_1~1_combout\,
	datad => \bloque_menos35|Equal0~1_combout\,
	combout => \bloque_menos35|total_seg[5]~5_combout\);

-- Location: LCCOMB_X33_Y26_N28
\bloque_menos35|total_seg[5]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|total_seg[5]~6_combout\ = (\bloque_menos35|Add0~10_combout\ & ((\bloque_menos35|total_seg[4]~1_combout\) # ((\bloque_menos35|total_seg[5]~5_combout\ & \bloque_menos35|total_seg\(5))))) # (!\bloque_menos35|Add0~10_combout\ & 
-- (\bloque_menos35|total_seg[5]~5_combout\ & (\bloque_menos35|total_seg\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Add0~10_combout\,
	datab => \bloque_menos35|total_seg[5]~5_combout\,
	datac => \bloque_menos35|total_seg\(5),
	datad => \bloque_menos35|total_seg[4]~1_combout\,
	combout => \bloque_menos35|total_seg[5]~6_combout\);

-- Location: FF_X33_Y26_N29
\bloque_menos35|total_seg[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|total_seg[5]~6_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|total_seg\(5));

-- Location: LCCOMB_X32_Y26_N24
\bloque_menos35|Equal0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Equal0~1_combout\ = (\bloque_menos35|total_seg\(1) & (!\bloque_menos35|total_seg\(0) & (\bloque_menos35|Equal0~0_combout\ & \bloque_menos35|total_seg\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|total_seg\(1),
	datab => \bloque_menos35|total_seg\(0),
	datac => \bloque_menos35|Equal0~0_combout\,
	datad => \bloque_menos35|total_seg\(5),
	combout => \bloque_menos35|Equal0~1_combout\);

-- Location: LCCOMB_X32_Y26_N2
\bloque_menos35|limite35~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|limite35~3_combout\ = (\bloque_menos35|contar~q\ & (!\bloque_menos35|clck_ant~q\ & (\bloque_menos35|u_clk|clk_aux~q\ & \bloque_menos35|Equal0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|contar~q\,
	datab => \bloque_menos35|clck_ant~q\,
	datac => \bloque_menos35|u_clk|clk_aux~q\,
	datad => \bloque_menos35|Equal0~1_combout\,
	combout => \bloque_menos35|limite35~3_combout\);

-- Location: LCCOMB_X31_Y26_N14
\bloque_menos35|contar~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|contar~0_combout\ = (!\bloque_menos35|process_1~0_combout\ & (!\bloque_menos35|limite35~3_combout\ & ((\bloque_menos35|contar~q\) # (!\bloque_menos35|pulso_start~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|process_1~0_combout\,
	datab => \bloque_menos35|pulso_start~combout\,
	datac => \bloque_menos35|contar~q\,
	datad => \bloque_menos35|limite35~3_combout\,
	combout => \bloque_menos35|contar~0_combout\);

-- Location: FF_X31_Y26_N15
\bloque_menos35|contar\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|contar~0_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|contar~q\);

-- Location: LCCOMB_X32_Y26_N26
\bloque_menos35|process_1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|process_1~1_combout\ = (\bloque_menos35|contar~q\ & (\bloque_menos35|u_clk|clk_aux~q\ & !\bloque_menos35|clck_ant~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|contar~q\,
	datac => \bloque_menos35|u_clk|clk_aux~q\,
	datad => \bloque_menos35|clck_ant~q\,
	combout => \bloque_menos35|process_1~1_combout\);

-- Location: LCCOMB_X33_Y26_N16
\bloque_menos35|Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Add0~0_combout\ = \bloque_menos35|total_seg\(0) $ (VCC)
-- \bloque_menos35|Add0~1\ = CARRY(\bloque_menos35|total_seg\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|total_seg\(0),
	datad => VCC,
	combout => \bloque_menos35|Add0~0_combout\,
	cout => \bloque_menos35|Add0~1\);

-- Location: LCCOMB_X32_Y26_N10
\bloque_menos35|total_seg[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|total_seg[0]~0_combout\ = (\bloque_menos35|process_1~1_combout\ & ((\bloque_menos35|LessThan2~0_combout\ & ((\bloque_menos35|Add0~0_combout\))) # (!\bloque_menos35|LessThan2~0_combout\ & (\bloque_menos35|Equal0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|process_1~1_combout\,
	datab => \bloque_menos35|Equal0~1_combout\,
	datac => \bloque_menos35|LessThan2~0_combout\,
	datad => \bloque_menos35|Add0~0_combout\,
	combout => \bloque_menos35|total_seg[0]~0_combout\);

-- Location: LCCOMB_X32_Y26_N16
\bloque_menos35|total_seg[0]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|total_seg[0]~2_combout\ = (\bloque_menos35|total_seg[0]~0_combout\) # ((\bloque_menos35|pulso_start~combout\ & (!\bloque_menos35|total_seg[4]~1_combout\ & \bloque_menos35|total_seg\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|pulso_start~combout\,
	datab => \bloque_menos35|total_seg[4]~1_combout\,
	datac => \bloque_menos35|total_seg\(0),
	datad => \bloque_menos35|total_seg[0]~0_combout\,
	combout => \bloque_menos35|total_seg[0]~2_combout\);

-- Location: FF_X32_Y26_N17
\bloque_menos35|total_seg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|total_seg[0]~2_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|total_seg\(0));

-- Location: LCCOMB_X33_Y26_N18
\bloque_menos35|Add0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Add0~2_combout\ = (\bloque_menos35|total_seg\(1) & (!\bloque_menos35|Add0~1\)) # (!\bloque_menos35|total_seg\(1) & ((\bloque_menos35|Add0~1\) # (GND)))
-- \bloque_menos35|Add0~3\ = CARRY((!\bloque_menos35|Add0~1\) # (!\bloque_menos35|total_seg\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|total_seg\(1),
	datad => VCC,
	cin => \bloque_menos35|Add0~1\,
	combout => \bloque_menos35|Add0~2_combout\,
	cout => \bloque_menos35|Add0~3\);

-- Location: LCCOMB_X33_Y26_N20
\bloque_menos35|Add0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Add0~4_combout\ = (\bloque_menos35|total_seg\(2) & (\bloque_menos35|Add0~3\ $ (GND))) # (!\bloque_menos35|total_seg\(2) & (!\bloque_menos35|Add0~3\ & VCC))
-- \bloque_menos35|Add0~5\ = CARRY((\bloque_menos35|total_seg\(2) & !\bloque_menos35|Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|total_seg\(2),
	datad => VCC,
	cin => \bloque_menos35|Add0~3\,
	combout => \bloque_menos35|Add0~4_combout\,
	cout => \bloque_menos35|Add0~5\);

-- Location: LCCOMB_X32_Y26_N28
\bloque_menos35|total_seg[4]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|total_seg[4]~8_combout\ = (\bloque_menos35|pulso_start~combout\ & (((!\bloque_menos35|LessThan2~0_combout\ & !\bloque_menos35|Equal0~1_combout\)) # (!\bloque_menos35|process_1~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110001001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|LessThan2~0_combout\,
	datab => \bloque_menos35|pulso_start~combout\,
	datac => \bloque_menos35|process_1~1_combout\,
	datad => \bloque_menos35|Equal0~1_combout\,
	combout => \bloque_menos35|total_seg[4]~8_combout\);

-- Location: LCCOMB_X32_Y26_N6
\bloque_menos35|total_seg[2]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|total_seg[2]~10_combout\ = (\bloque_menos35|total_seg[4]~8_combout\ & (((\bloque_menos35|total_seg\(2))))) # (!\bloque_menos35|total_seg[4]~8_combout\ & (\bloque_menos35|Add0~4_combout\ & (\bloque_menos35|total_seg[4]~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Add0~4_combout\,
	datab => \bloque_menos35|total_seg[4]~1_combout\,
	datac => \bloque_menos35|total_seg\(2),
	datad => \bloque_menos35|total_seg[4]~8_combout\,
	combout => \bloque_menos35|total_seg[2]~10_combout\);

-- Location: FF_X32_Y26_N7
\bloque_menos35|total_seg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|total_seg[2]~10_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|total_seg\(2));

-- Location: LCCOMB_X32_Y26_N12
\bloque_menos35|total_seg[3]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|total_seg[3]~9_combout\ = (\bloque_menos35|total_seg[4]~8_combout\ & (((\bloque_menos35|total_seg\(3))))) # (!\bloque_menos35|total_seg[4]~8_combout\ & (\bloque_menos35|Add0~6_combout\ & (\bloque_menos35|total_seg[4]~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Add0~6_combout\,
	datab => \bloque_menos35|total_seg[4]~1_combout\,
	datac => \bloque_menos35|total_seg\(3),
	datad => \bloque_menos35|total_seg[4]~8_combout\,
	combout => \bloque_menos35|total_seg[3]~9_combout\);

-- Location: FF_X32_Y26_N13
\bloque_menos35|total_seg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|total_seg[3]~9_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|total_seg\(3));

-- Location: LCCOMB_X32_Y26_N4
\bloque_menos35|LessThan2~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|LessThan2~1_combout\ = (\bloque_menos35|total_seg\(1)) # ((\bloque_menos35|total_seg\(3)) # ((\bloque_menos35|total_seg\(4)) # (\bloque_menos35|total_seg\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|total_seg\(1),
	datab => \bloque_menos35|total_seg\(3),
	datac => \bloque_menos35|total_seg\(4),
	datad => \bloque_menos35|total_seg\(2),
	combout => \bloque_menos35|LessThan2~1_combout\);

-- Location: LCCOMB_X32_Y26_N14
\bloque_menos35|total_seg[4]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|total_seg[4]~1_combout\ = (\bloque_menos35|process_1~1_combout\ & ((!\bloque_menos35|total_seg\(5)) # (!\bloque_menos35|LessThan2~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|LessThan2~1_combout\,
	datac => \bloque_menos35|process_1~1_combout\,
	datad => \bloque_menos35|total_seg\(5),
	combout => \bloque_menos35|total_seg[4]~1_combout\);

-- Location: LCCOMB_X32_Y26_N0
\bloque_menos35|total_seg[1]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|total_seg[1]~3_combout\ = (\bloque_menos35|process_1~1_combout\ & ((\bloque_menos35|LessThan2~0_combout\ & ((\bloque_menos35|Add0~2_combout\))) # (!\bloque_menos35|LessThan2~0_combout\ & (\bloque_menos35|Equal0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|process_1~1_combout\,
	datab => \bloque_menos35|Equal0~1_combout\,
	datac => \bloque_menos35|LessThan2~0_combout\,
	datad => \bloque_menos35|Add0~2_combout\,
	combout => \bloque_menos35|total_seg[1]~3_combout\);

-- Location: LCCOMB_X32_Y26_N22
\bloque_menos35|total_seg[1]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|total_seg[1]~4_combout\ = (\bloque_menos35|total_seg[1]~3_combout\) # ((\bloque_menos35|pulso_start~combout\ & (!\bloque_menos35|total_seg[4]~1_combout\ & \bloque_menos35|total_seg\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|pulso_start~combout\,
	datab => \bloque_menos35|total_seg[4]~1_combout\,
	datac => \bloque_menos35|total_seg\(1),
	datad => \bloque_menos35|total_seg[1]~3_combout\,
	combout => \bloque_menos35|total_seg[1]~4_combout\);

-- Location: FF_X32_Y26_N23
\bloque_menos35|total_seg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|total_seg[1]~4_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|total_seg\(1));

-- Location: LCCOMB_X32_Y26_N20
\bloque_menos35|LessThan2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|LessThan2~0_combout\ = ((!\bloque_menos35|total_seg\(1) & \bloque_menos35|Equal0~0_combout\)) # (!\bloque_menos35|total_seg\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|total_seg\(1),
	datab => \bloque_menos35|Equal0~0_combout\,
	datad => \bloque_menos35|total_seg\(5),
	combout => \bloque_menos35|LessThan2~0_combout\);

-- Location: LCCOMB_X31_Y26_N24
\bloque_menos35|limite35~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|limite35~2_combout\ = (\bloque_menos35|LessThan2~0_combout\ & (\bloque_menos35|pulso_start~combout\ & (\bloque_menos35|limite35~q\))) # (!\bloque_menos35|LessThan2~0_combout\ & ((\bloque_menos35|limite35~3_combout\) # 
-- ((\bloque_menos35|pulso_start~combout\ & \bloque_menos35|limite35~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|LessThan2~0_combout\,
	datab => \bloque_menos35|pulso_start~combout\,
	datac => \bloque_menos35|limite35~q\,
	datad => \bloque_menos35|limite35~3_combout\,
	combout => \bloque_menos35|limite35~2_combout\);

-- Location: FF_X31_Y26_N25
\bloque_menos35|limite35\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|limite35~2_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|limite35~q\);

-- Location: LCCOMB_X31_Y26_N26
\bloque_exceso|inicio_ant~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|inicio_ant~feeder_combout\ = \bloque_menos35|limite35~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \bloque_menos35|limite35~q\,
	combout => \bloque_exceso|inicio_ant~feeder_combout\);

-- Location: FF_X31_Y26_N27
\bloque_exceso|inicio_ant\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_exceso|inicio_ant~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_exceso|inicio_ant~q\);

-- Location: LCCOMB_X31_Y26_N6
\bloque_exceso|process_0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|process_0~0_combout\ = (!\bloque_exceso|inicio_ant~q\ & \bloque_menos35|limite35~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|inicio_ant~q\,
	datad => \bloque_menos35|limite35~q\,
	combout => \bloque_exceso|process_0~0_combout\);

-- Location: FF_X31_Y26_N7
\bloque_exceso|pulso_inicio\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_exceso|process_0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_exceso|pulso_inicio~q\);

-- Location: LCCOMB_X31_Y26_N4
\bloque_exceso|alarma_int~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|alarma_int~0_combout\ = (\bloque_exceso|contando~q\ & (!\bloque_exceso|pulso_stop~q\)) # (!\bloque_exceso|contando~q\ & ((\bloque_exceso|pulso_inicio~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|pulso_stop~q\,
	datac => \bloque_exceso|contando~q\,
	datad => \bloque_exceso|pulso_inicio~q\,
	combout => \bloque_exceso|alarma_int~0_combout\);

-- Location: FF_X31_Y26_N5
\bloque_exceso|contando\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_exceso|alarma_int~0_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_exceso|contando~q\);

-- Location: LCCOMB_X32_Y26_N18
\bloque_menos35|ledfelicitacion~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|ledfelicitacion~0_combout\ = ((\bloque_menos35|Equal0~0_combout\ & ((!\bloque_menos35|total_seg\(0)) # (!\bloque_menos35|total_seg\(1))))) # (!\bloque_menos35|total_seg\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|total_seg\(1),
	datab => \bloque_menos35|total_seg\(0),
	datac => \bloque_menos35|Equal0~0_combout\,
	datad => \bloque_menos35|total_seg\(5),
	combout => \bloque_menos35|ledfelicitacion~0_combout\);

-- Location: LCCOMB_X31_Y26_N22
\bloque_menos35|ledfelicitacion~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|ledfelicitacion~1_combout\ = (\bloque_menos35|process_1~0_combout\ & ((\bloque_menos35|ledfelicitacion~0_combout\) # ((\bloque_menos35|pulso_start~combout\ & \bloque_menos35|ledfelicitacion~q\)))) # (!\bloque_menos35|process_1~0_combout\ & 
-- (\bloque_menos35|pulso_start~combout\ & (\bloque_menos35|ledfelicitacion~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|process_1~0_combout\,
	datab => \bloque_menos35|pulso_start~combout\,
	datac => \bloque_menos35|ledfelicitacion~q\,
	datad => \bloque_menos35|ledfelicitacion~0_combout\,
	combout => \bloque_menos35|ledfelicitacion~1_combout\);

-- Location: FF_X31_Y26_N23
\bloque_menos35|ledfelicitacion\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_menos35|ledfelicitacion~1_combout\,
	clrn => \reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_menos35|ledfelicitacion~q\);

-- Location: LCCOMB_X30_Y26_N14
\bloque_exceso|tiempo_extra[0]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|tiempo_extra[0]~7_combout\ = \bloque_exceso|tiempo_extra\(0) $ (VCC)
-- \bloque_exceso|tiempo_extra[0]~8\ = CARRY(\bloque_exceso|tiempo_extra\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|tiempo_extra\(0),
	datad => VCC,
	combout => \bloque_exceso|tiempo_extra[0]~7_combout\,
	cout => \bloque_exceso|tiempo_extra[0]~8\);

-- Location: LCCOMB_X30_Y26_N30
\bloque_exceso|process_2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|process_2~0_combout\ = ((\bloque_menos35|clck_ant~q\) # (!\bloque_menos35|u_clk|clk_aux~q\)) # (!\bloque_exceso|contando~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|contando~q\,
	datac => \bloque_menos35|u_clk|clk_aux~q\,
	datad => \bloque_menos35|clck_ant~q\,
	combout => \bloque_exceso|process_2~0_combout\);

-- Location: LCCOMB_X30_Y26_N12
\bloque_exceso|tiempo_extra[6]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|tiempo_extra[6]~9_combout\ = (\bloque_exceso|pulso_inicio~q\) # ((!\bloque_menos35|clck_ant~q\ & (\bloque_menos35|u_clk|clk_aux~q\ & \bloque_exceso|contando~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|pulso_inicio~q\,
	datab => \bloque_menos35|clck_ant~q\,
	datac => \bloque_menos35|u_clk|clk_aux~q\,
	datad => \bloque_exceso|contando~q\,
	combout => \bloque_exceso|tiempo_extra[6]~9_combout\);

-- Location: FF_X30_Y26_N15
\bloque_exceso|tiempo_extra[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_exceso|tiempo_extra[0]~7_combout\,
	clrn => \reset~input_o\,
	sclr => \bloque_exceso|process_2~0_combout\,
	ena => \bloque_exceso|tiempo_extra[6]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_exceso|tiempo_extra\(0));

-- Location: LCCOMB_X30_Y26_N16
\bloque_exceso|tiempo_extra[1]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|tiempo_extra[1]~10_combout\ = (\bloque_exceso|tiempo_extra\(1) & (!\bloque_exceso|tiempo_extra[0]~8\)) # (!\bloque_exceso|tiempo_extra\(1) & ((\bloque_exceso|tiempo_extra[0]~8\) # (GND)))
-- \bloque_exceso|tiempo_extra[1]~11\ = CARRY((!\bloque_exceso|tiempo_extra[0]~8\) # (!\bloque_exceso|tiempo_extra\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|tiempo_extra\(1),
	datad => VCC,
	cin => \bloque_exceso|tiempo_extra[0]~8\,
	combout => \bloque_exceso|tiempo_extra[1]~10_combout\,
	cout => \bloque_exceso|tiempo_extra[1]~11\);

-- Location: FF_X30_Y26_N17
\bloque_exceso|tiempo_extra[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_exceso|tiempo_extra[1]~10_combout\,
	clrn => \reset~input_o\,
	sclr => \bloque_exceso|process_2~0_combout\,
	ena => \bloque_exceso|tiempo_extra[6]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_exceso|tiempo_extra\(1));

-- Location: LCCOMB_X30_Y26_N18
\bloque_exceso|tiempo_extra[2]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|tiempo_extra[2]~12_combout\ = (\bloque_exceso|tiempo_extra\(2) & (\bloque_exceso|tiempo_extra[1]~11\ $ (GND))) # (!\bloque_exceso|tiempo_extra\(2) & (!\bloque_exceso|tiempo_extra[1]~11\ & VCC))
-- \bloque_exceso|tiempo_extra[2]~13\ = CARRY((\bloque_exceso|tiempo_extra\(2) & !\bloque_exceso|tiempo_extra[1]~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|tiempo_extra\(2),
	datad => VCC,
	cin => \bloque_exceso|tiempo_extra[1]~11\,
	combout => \bloque_exceso|tiempo_extra[2]~12_combout\,
	cout => \bloque_exceso|tiempo_extra[2]~13\);

-- Location: FF_X30_Y26_N19
\bloque_exceso|tiempo_extra[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_exceso|tiempo_extra[2]~12_combout\,
	clrn => \reset~input_o\,
	sclr => \bloque_exceso|process_2~0_combout\,
	ena => \bloque_exceso|tiempo_extra[6]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_exceso|tiempo_extra\(2));

-- Location: LCCOMB_X30_Y26_N20
\bloque_exceso|tiempo_extra[3]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|tiempo_extra[3]~14_combout\ = (\bloque_exceso|tiempo_extra\(3) & (!\bloque_exceso|tiempo_extra[2]~13\)) # (!\bloque_exceso|tiempo_extra\(3) & ((\bloque_exceso|tiempo_extra[2]~13\) # (GND)))
-- \bloque_exceso|tiempo_extra[3]~15\ = CARRY((!\bloque_exceso|tiempo_extra[2]~13\) # (!\bloque_exceso|tiempo_extra\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|tiempo_extra\(3),
	datad => VCC,
	cin => \bloque_exceso|tiempo_extra[2]~13\,
	combout => \bloque_exceso|tiempo_extra[3]~14_combout\,
	cout => \bloque_exceso|tiempo_extra[3]~15\);

-- Location: FF_X30_Y26_N21
\bloque_exceso|tiempo_extra[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_exceso|tiempo_extra[3]~14_combout\,
	clrn => \reset~input_o\,
	sclr => \bloque_exceso|process_2~0_combout\,
	ena => \bloque_exceso|tiempo_extra[6]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_exceso|tiempo_extra\(3));

-- Location: LCCOMB_X30_Y26_N22
\bloque_exceso|tiempo_extra[4]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|tiempo_extra[4]~16_combout\ = (\bloque_exceso|tiempo_extra\(4) & (\bloque_exceso|tiempo_extra[3]~15\ $ (GND))) # (!\bloque_exceso|tiempo_extra\(4) & (!\bloque_exceso|tiempo_extra[3]~15\ & VCC))
-- \bloque_exceso|tiempo_extra[4]~17\ = CARRY((\bloque_exceso|tiempo_extra\(4) & !\bloque_exceso|tiempo_extra[3]~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|tiempo_extra\(4),
	datad => VCC,
	cin => \bloque_exceso|tiempo_extra[3]~15\,
	combout => \bloque_exceso|tiempo_extra[4]~16_combout\,
	cout => \bloque_exceso|tiempo_extra[4]~17\);

-- Location: FF_X30_Y26_N23
\bloque_exceso|tiempo_extra[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_exceso|tiempo_extra[4]~16_combout\,
	clrn => \reset~input_o\,
	sclr => \bloque_exceso|process_2~0_combout\,
	ena => \bloque_exceso|tiempo_extra[6]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_exceso|tiempo_extra\(4));

-- Location: LCCOMB_X30_Y26_N24
\bloque_exceso|tiempo_extra[5]~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|tiempo_extra[5]~18_combout\ = (\bloque_exceso|tiempo_extra\(5) & (!\bloque_exceso|tiempo_extra[4]~17\)) # (!\bloque_exceso|tiempo_extra\(5) & ((\bloque_exceso|tiempo_extra[4]~17\) # (GND)))
-- \bloque_exceso|tiempo_extra[5]~19\ = CARRY((!\bloque_exceso|tiempo_extra[4]~17\) # (!\bloque_exceso|tiempo_extra\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|tiempo_extra\(5),
	datad => VCC,
	cin => \bloque_exceso|tiempo_extra[4]~17\,
	combout => \bloque_exceso|tiempo_extra[5]~18_combout\,
	cout => \bloque_exceso|tiempo_extra[5]~19\);

-- Location: FF_X30_Y26_N25
\bloque_exceso|tiempo_extra[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_exceso|tiempo_extra[5]~18_combout\,
	clrn => \reset~input_o\,
	sclr => \bloque_exceso|process_2~0_combout\,
	ena => \bloque_exceso|tiempo_extra[6]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_exceso|tiempo_extra\(5));

-- Location: LCCOMB_X30_Y26_N26
\bloque_exceso|tiempo_extra[6]~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|tiempo_extra[6]~20_combout\ = \bloque_exceso|tiempo_extra\(6) $ (!\bloque_exceso|tiempo_extra[5]~19\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|tiempo_extra\(6),
	cin => \bloque_exceso|tiempo_extra[5]~19\,
	combout => \bloque_exceso|tiempo_extra[6]~20_combout\);

-- Location: FF_X30_Y26_N27
\bloque_exceso|tiempo_extra[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \bloque_exceso|tiempo_extra[6]~20_combout\,
	clrn => \reset~input_o\,
	sclr => \bloque_exceso|process_2~0_combout\,
	ena => \bloque_exceso|tiempo_extra[6]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_exceso|tiempo_extra\(6));

-- Location: LCCOMB_X30_Y26_N4
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ = \bloque_exceso|tiempo_extra\(4) $ (VCC)
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ = CARRY(\bloque_exceso|tiempo_extra\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|tiempo_extra\(4),
	datad => VCC,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	cout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\);

-- Location: LCCOMB_X30_Y26_N6
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ = (\bloque_exceso|tiempo_extra\(5) & (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ & VCC)) # (!\bloque_exceso|tiempo_extra\(5) & 
-- (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\))
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ = CARRY((!\bloque_exceso|tiempo_extra\(5) & !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|tiempo_extra\(5),
	datad => VCC,
	cin => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	cout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\);

-- Location: LCCOMB_X30_Y26_N8
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ = (\bloque_exceso|tiempo_extra\(6) & (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ $ (GND))) # (!\bloque_exceso|tiempo_extra\(6) & 
-- (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ & VCC))
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ = CARRY((\bloque_exceso|tiempo_extra\(6) & !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|tiempo_extra\(6),
	datad => VCC,
	cin => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	cout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\);

-- Location: LCCOMB_X30_Y26_N10
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ = !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\);

-- Location: LCCOMB_X29_Y26_N12
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[24]~39\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[24]~39_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ & !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[24]~39_combout\);

-- Location: LCCOMB_X30_Y26_N28
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[24]~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[24]~38_combout\ = (\bloque_exceso|tiempo_extra\(6) & \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|tiempo_extra\(6),
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[24]~38_combout\);

-- Location: LCCOMB_X29_Y26_N26
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[23]~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[23]~40_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \bloque_exceso|tiempo_extra\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \bloque_exceso|tiempo_extra\(5),
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[23]~40_combout\);

-- Location: LCCOMB_X29_Y26_N28
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[23]~41\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[23]~41_combout\ = (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[23]~41_combout\);

-- Location: LCCOMB_X29_Y26_N10
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[22]~43\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[22]~43_combout\ = (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[22]~43_combout\);

-- Location: LCCOMB_X28_Y26_N28
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[22]~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[22]~42_combout\ = (\bloque_exceso|tiempo_extra\(4) & \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|tiempo_extra\(4),
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[22]~42_combout\);

-- Location: LCCOMB_X29_Y26_N6
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[21]~45\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[21]~45_combout\ = (\bloque_exceso|tiempo_extra\(3) & !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|tiempo_extra\(3),
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[21]~45_combout\);

-- Location: LCCOMB_X29_Y26_N4
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[21]~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[21]~44_combout\ = (\bloque_exceso|tiempo_extra\(3) & \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|tiempo_extra\(3),
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[21]~44_combout\);

-- Location: LCCOMB_X29_Y26_N16
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ = (((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[21]~45_combout\) # (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[21]~44_combout\)))
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ = CARRY((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[21]~45_combout\) # (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[21]~44_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[21]~45_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[21]~44_combout\,
	datad => VCC,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	cout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\);

-- Location: LCCOMB_X29_Y26_N18
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & (((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[22]~43_combout\) # 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[22]~42_combout\)))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[22]~43_combout\ & 
-- (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[22]~42_combout\)))
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ = CARRY((!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[22]~43_combout\ & (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[22]~42_combout\ & 
-- !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[22]~43_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[22]~42_combout\,
	datad => VCC,
	cin => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	cout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\);

-- Location: LCCOMB_X29_Y26_N20
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & (((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[23]~40_combout\) # 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[23]~41_combout\)))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & ((((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[23]~40_combout\) # 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[23]~41_combout\)))))
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ = CARRY((!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[23]~40_combout\) # 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[23]~41_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[23]~40_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[23]~41_combout\,
	datad => VCC,
	cin => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	cout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\);

-- Location: LCCOMB_X29_Y26_N22
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ & (((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[24]~39_combout\) # 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[24]~38_combout\)))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ & (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[24]~39_combout\ & 
-- (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[24]~38_combout\)))
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ = CARRY((!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[24]~39_combout\ & (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[24]~38_combout\ & 
-- !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[24]~39_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[24]~38_combout\,
	datad => VCC,
	cin => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\,
	cout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\);

-- Location: LCCOMB_X29_Y26_N24
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ = \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\);

-- Location: LCCOMB_X30_Y28_N12
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[32]~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[32]~46_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\ & !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\,
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[32]~46_combout\);

-- Location: LCCOMB_X30_Y26_N0
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[32]~67\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[32]~67_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ 
-- & ((\bloque_exceso|tiempo_extra\(6)))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \bloque_exceso|tiempo_extra\(6),
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[32]~67_combout\);

-- Location: LCCOMB_X30_Y28_N10
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[31]~47\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[31]~47_combout\ = (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[31]~47_combout\);

-- Location: LCCOMB_X29_Y26_N0
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[31]~68\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[31]~68_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ 
-- & ((\bloque_exceso|tiempo_extra\(5)))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \bloque_exceso|tiempo_extra\(5),
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[31]~68_combout\);

-- Location: LCCOMB_X30_Y26_N2
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[30]~69\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[30]~69_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ 
-- & (\bloque_exceso|tiempo_extra\(4))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|tiempo_extra\(4),
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[30]~69_combout\);

-- Location: LCCOMB_X30_Y28_N0
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[30]~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[30]~48_combout\ = (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[30]~48_combout\);

-- Location: LCCOMB_X31_Y28_N4
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[29]~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[29]~50_combout\ = (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[29]~50_combout\);

-- Location: LCCOMB_X29_Y27_N0
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[29]~49\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[29]~49_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \bloque_exceso|tiempo_extra\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|tiempo_extra\(3),
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[29]~49_combout\);

-- Location: LCCOMB_X29_Y28_N0
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[28]~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[28]~52_combout\ = (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \bloque_exceso|tiempo_extra\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \bloque_exceso|tiempo_extra\(2),
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[28]~52_combout\);

-- Location: LCCOMB_X30_Y27_N0
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[28]~51\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[28]~51_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \bloque_exceso|tiempo_extra\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|tiempo_extra\(2),
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[28]~51_combout\);

-- Location: LCCOMB_X30_Y28_N14
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ = (((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[28]~52_combout\) # (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[28]~51_combout\)))
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ = CARRY((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[28]~52_combout\) # (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[28]~51_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[28]~52_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[28]~51_combout\,
	datad => VCC,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	cout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\);

-- Location: LCCOMB_X30_Y28_N16
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[29]~50_combout\) # 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[29]~49_combout\)))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[29]~50_combout\ & 
-- (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[29]~49_combout\)))
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ = CARRY((!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[29]~50_combout\ & (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[29]~49_combout\ & 
-- !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[29]~50_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[29]~49_combout\,
	datad => VCC,
	cin => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	cout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\);

-- Location: LCCOMB_X30_Y28_N18
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & (((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[30]~69_combout\) # 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[30]~48_combout\)))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[30]~69_combout\) # 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[30]~48_combout\)))))
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ = CARRY((!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[30]~69_combout\) # 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[30]~48_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[30]~69_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[30]~48_combout\,
	datad => VCC,
	cin => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	cout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\);

-- Location: LCCOMB_X30_Y28_N20
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ & (((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[31]~47_combout\) # 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[31]~68_combout\)))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ & (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[31]~47_combout\ & 
-- (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[31]~68_combout\)))
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ = CARRY((!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[31]~47_combout\ & (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[31]~68_combout\ & 
-- !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[31]~47_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[31]~68_combout\,
	datad => VCC,
	cin => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\,
	cout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\);

-- Location: LCCOMB_X30_Y28_N22
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ & ((((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[32]~46_combout\) # 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[32]~67_combout\))))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[32]~46_combout\) # 
-- ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[32]~67_combout\) # (GND))))
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\ = CARRY((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[32]~46_combout\) # ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[32]~67_combout\) # 
-- (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111011101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[32]~46_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[32]~67_combout\,
	datad => VCC,
	cin => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	cout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\);

-- Location: LCCOMB_X30_Y28_N24
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ = !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\);

-- Location: LCCOMB_X31_Y28_N10
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[35]~53\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[35]~53_combout\ = (\bloque_exceso|tiempo_extra\(1) & \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|tiempo_extra\(1),
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[35]~53_combout\);

-- Location: LCCOMB_X31_Y28_N8
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[35]~54\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[35]~54_combout\ = (\bloque_exceso|tiempo_extra\(1) & !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|tiempo_extra\(1),
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[35]~54_combout\);

-- Location: LCCOMB_X31_Y28_N16
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\ = (((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[35]~53_combout\) # (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[35]~54_combout\)))
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ = CARRY((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[35]~53_combout\) # (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[35]~54_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[35]~53_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[35]~54_combout\,
	datad => VCC,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	cout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\);

-- Location: LCCOMB_X31_Y28_N30
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[40]~55\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[40]~55_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[40]~55_combout\);

-- Location: LCCOMB_X30_Y28_N30
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[40]~64\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[40]~64_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[32]~67_combout\) # 
-- ((\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\ & !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[32]~67_combout\,
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[40]~64_combout\);

-- Location: LCCOMB_X30_Y28_N8
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[39]~65\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[39]~65_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[31]~68_combout\) # 
-- ((\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ & !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[31]~68_combout\,
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[39]~65_combout\);

-- Location: LCCOMB_X30_Y28_N6
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[39]~56\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[39]~56_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\ & !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~6_combout\,
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[39]~56_combout\);

-- Location: LCCOMB_X30_Y28_N2
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[38]~66\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[38]~66_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[30]~69_combout\) # 
-- ((\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ & !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[30]~69_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[38]~66_combout\);

-- Location: LCCOMB_X30_Y28_N28
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[38]~57\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[38]~57_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ & !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[38]~57_combout\);

-- Location: LCCOMB_X30_Y28_N26
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~58\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~58_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ & !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~58_combout\);

-- Location: LCCOMB_X31_Y28_N2
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~70\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~70_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ 
-- & (\bloque_exceso|tiempo_extra\(3))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	datac => \bloque_exceso|tiempo_extra\(3),
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~70_combout\);

-- Location: LCCOMB_X31_Y28_N12
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~59\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~59_combout\ = (\bloque_exceso|tiempo_extra\(2) & \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|tiempo_extra\(2),
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~59_combout\);

-- Location: LCCOMB_X30_Y28_N4
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~60\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~60_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ & !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~60_combout\);

-- Location: LCCOMB_X31_Y28_N18
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & (((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~59_combout\) # 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~60_combout\)))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ & (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~59_combout\ & 
-- (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~60_combout\)))
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ = CARRY((!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~59_combout\ & (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~60_combout\ & 
-- !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~59_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~60_combout\,
	datad => VCC,
	cin => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	cout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\);

-- Location: LCCOMB_X31_Y28_N20
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & (((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~58_combout\) # 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~70_combout\)))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & ((((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~58_combout\) # 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~70_combout\)))))
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ = CARRY((!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~58_combout\) # 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~70_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~58_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~70_combout\,
	datad => VCC,
	cin => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	cout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\);

-- Location: LCCOMB_X31_Y28_N22
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\ = CARRY((!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[38]~66_combout\ & (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[38]~57_combout\ & 
-- !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[38]~66_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[38]~57_combout\,
	datad => VCC,
	cin => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\,
	cout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\);

-- Location: LCCOMB_X31_Y28_N24
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9_cout\ = CARRY((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[39]~65_combout\) # ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[39]~56_combout\) # 
-- (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[39]~65_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[39]~56_combout\,
	datad => VCC,
	cin => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\,
	cout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9_cout\);

-- Location: LCCOMB_X31_Y28_N26
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~11_cout\ = CARRY((!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[40]~55_combout\ & (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[40]~64_combout\ & 
-- !\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[40]~55_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[40]~64_combout\,
	datad => VCC,
	cin => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[5]~9_cout\,
	cout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~11_cout\);

-- Location: LCCOMB_X31_Y28_N28
\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ = \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~11_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[6]~11_cout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\);

-- Location: LCCOMB_X31_Y28_N14
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & (\bloque_exceso|tiempo_extra\(1))) # 
-- (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|tiempo_extra\(1),
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[1]~0_combout\,
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\);

-- Location: LCCOMB_X31_Y28_N6
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & (((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~58_combout\) # 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~70_combout\)))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[3]~4_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~58_combout\,
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[37]~70_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\);

-- Location: LCCOMB_X31_Y28_N0
\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~59_combout\) # 
-- ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~60_combout\)))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\ & 
-- (((\bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~59_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[2]~2_combout\,
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[36]~60_combout\,
	datad => \bloque_exceso|Mod0|auto_generated|divider|divider|add_sub_6_result_int[7]~12_combout\,
	combout => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\);

-- Location: LCCOMB_X32_Y28_N0
\bloque_exceso|u_uni|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_uni|Mux6~0_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\ & (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\)) # 
-- (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\ & (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\ $ (((!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\ & 
-- \bloque_exceso|tiempo_extra\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100111011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\,
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\,
	datad => \bloque_exceso|tiempo_extra\(0),
	combout => \bloque_exceso|u_uni|Mux6~0_combout\);

-- Location: LCCOMB_X32_Y28_N2
\bloque_exceso|u_uni|Mux6~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_uni|Mux6~1_combout\ = (\bloque_exceso|u_uni|Mux6~0_combout\) # (!\bloque_menos35|limite35~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|limite35~q\,
	datad => \bloque_exceso|u_uni|Mux6~0_combout\,
	combout => \bloque_exceso|u_uni|Mux6~1_combout\);

-- Location: LCCOMB_X32_Y28_N8
\bloque_exceso|u_uni|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_uni|Mux5~0_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\) # 
-- ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\)))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\ & (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\ & 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\ $ (\bloque_exceso|tiempo_extra\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\,
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\,
	datad => \bloque_exceso|tiempo_extra\(0),
	combout => \bloque_exceso|u_uni|Mux5~0_combout\);

-- Location: LCCOMB_X32_Y28_N6
\bloque_exceso|u_uni|Mux5~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_uni|Mux5~1_combout\ = (\bloque_exceso|u_uni|Mux5~0_combout\) # (!\bloque_menos35|limite35~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|u_uni|Mux5~0_combout\,
	datac => \bloque_menos35|limite35~q\,
	combout => \bloque_exceso|u_uni|Mux5~1_combout\);

-- Location: LCCOMB_X32_Y28_N28
\bloque_exceso|u_uni|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_uni|Mux4~0_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\ & (((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\)))) # 
-- (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\ & (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\) # 
-- (!\bloque_exceso|tiempo_extra\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\,
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\,
	datad => \bloque_exceso|tiempo_extra\(0),
	combout => \bloque_exceso|u_uni|Mux4~0_combout\);

-- Location: LCCOMB_X32_Y28_N30
\bloque_exceso|u_uni|Mux4~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_uni|Mux4~1_combout\ = (\bloque_exceso|u_uni|Mux4~0_combout\) # (!\bloque_menos35|limite35~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|limite35~q\,
	datad => \bloque_exceso|u_uni|Mux4~0_combout\,
	combout => \bloque_exceso|u_uni|Mux4~1_combout\);

-- Location: LCCOMB_X32_Y28_N12
\bloque_exceso|u_uni|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_uni|Mux3~0_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\) # 
-- ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\ & \bloque_exceso|tiempo_extra\(0))))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\ & 
-- (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\ $ (((!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\ & \bloque_exceso|tiempo_extra\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110100111011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\,
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\,
	datad => \bloque_exceso|tiempo_extra\(0),
	combout => \bloque_exceso|u_uni|Mux3~0_combout\);

-- Location: LCCOMB_X32_Y28_N22
\bloque_exceso|u_uni|Mux3~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_uni|Mux3~1_combout\ = (\bloque_exceso|u_uni|Mux3~0_combout\) # (!\bloque_menos35|limite35~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|limite35~q\,
	datad => \bloque_exceso|u_uni|Mux3~0_combout\,
	combout => \bloque_exceso|u_uni|Mux3~1_combout\);

-- Location: LCCOMB_X32_Y28_N24
\bloque_exceso|u_uni|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_uni|Mux2~0_combout\ = (\bloque_exceso|tiempo_extra\(0)) # ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\ & (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\)) # 
-- (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\,
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\,
	datad => \bloque_exceso|tiempo_extra\(0),
	combout => \bloque_exceso|u_uni|Mux2~0_combout\);

-- Location: LCCOMB_X32_Y28_N18
\bloque_exceso|u_uni|Mux2~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_uni|Mux2~1_combout\ = (\bloque_exceso|u_uni|Mux2~0_combout\) # (!\bloque_menos35|limite35~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|limite35~q\,
	datad => \bloque_exceso|u_uni|Mux2~0_combout\,
	combout => \bloque_exceso|u_uni|Mux2~1_combout\);

-- Location: LCCOMB_X32_Y28_N20
\bloque_exceso|u_uni|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_uni|Mux1~0_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\ & ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\) # 
-- ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\ & \bloque_exceso|tiempo_extra\(0))))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\ & 
-- ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\) # ((!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\ & \bloque_exceso|tiempo_extra\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101111001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\,
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\,
	datad => \bloque_exceso|tiempo_extra\(0),
	combout => \bloque_exceso|u_uni|Mux1~0_combout\);

-- Location: LCCOMB_X32_Y28_N14
\bloque_exceso|u_uni|Mux1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_uni|Mux1~1_combout\ = (\bloque_exceso|u_uni|Mux1~0_combout\) # (!\bloque_menos35|limite35~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|limite35~q\,
	datad => \bloque_exceso|u_uni|Mux1~0_combout\,
	combout => \bloque_exceso|u_uni|Mux1~1_combout\);

-- Location: LCCOMB_X32_Y28_N16
\bloque_exceso|u_uni|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_uni|Mux0~0_combout\ = (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\ & (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\ & ((!\bloque_exceso|tiempo_extra\(0)) # 
-- (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\)))) # (!\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\ & (\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\ $ 
-- ((\bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001011000110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[43]~61_combout\,
	datab => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[45]~63_combout\,
	datac => \bloque_exceso|Mod0|auto_generated|divider|divider|StageOut[44]~62_combout\,
	datad => \bloque_exceso|tiempo_extra\(0),
	combout => \bloque_exceso|u_uni|Mux0~0_combout\);

-- Location: LCCOMB_X32_Y28_N10
\bloque_exceso|u_uni|Mux0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_uni|Mux0~1_combout\ = (!\bloque_exceso|u_uni|Mux0~0_combout\) # (!\bloque_menos35|limite35~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|limite35~q\,
	datad => \bloque_exceso|u_uni|Mux0~0_combout\,
	combout => \bloque_exceso|u_uni|Mux0~1_combout\);

-- Location: LCCOMB_X29_Y25_N10
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ = \bloque_exceso|tiempo_extra\(4) $ (VCC)
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ = CARRY(\bloque_exceso|tiempo_extra\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|tiempo_extra\(4),
	datad => VCC,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	cout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\);

-- Location: LCCOMB_X29_Y25_N12
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ = (\bloque_exceso|tiempo_extra\(5) & (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ & VCC)) # (!\bloque_exceso|tiempo_extra\(5) & 
-- (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\))
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ = CARRY((!\bloque_exceso|tiempo_extra\(5) & !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|tiempo_extra\(5),
	datad => VCC,
	cin => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	cout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\);

-- Location: LCCOMB_X29_Y25_N14
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ = (\bloque_exceso|tiempo_extra\(6) & (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ $ (GND))) # (!\bloque_exceso|tiempo_extra\(6) & 
-- (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ & VCC))
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ = CARRY((\bloque_exceso|tiempo_extra\(6) & !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|tiempo_extra\(6),
	datad => VCC,
	cin => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	cout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\);

-- Location: LCCOMB_X29_Y25_N16
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ = !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\);

-- Location: LCCOMB_X29_Y25_N8
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[17]~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[17]~28_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \bloque_exceso|tiempo_extra\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \bloque_exceso|tiempo_extra\(5),
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[17]~28_combout\);

-- Location: LCCOMB_X29_Y25_N2
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[17]~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[17]~29_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ & !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[17]~29_combout\);

-- Location: LCCOMB_X29_Y26_N8
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[16]~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[16]~31_combout\ = (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[16]~31_combout\);

-- Location: LCCOMB_X29_Y25_N4
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[16]~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[16]~30_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \bloque_exceso|tiempo_extra\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \bloque_exceso|tiempo_extra\(4),
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[16]~30_combout\);

-- Location: LCCOMB_X29_Y26_N30
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[15]~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[15]~32_combout\ = (\bloque_exceso|tiempo_extra\(3) & \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|tiempo_extra\(3),
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[15]~32_combout\);

-- Location: LCCOMB_X29_Y26_N14
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[15]~33\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[15]~33_combout\ = (\bloque_exceso|tiempo_extra\(3) & !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|tiempo_extra\(3),
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[15]~33_combout\);

-- Location: LCCOMB_X29_Y25_N22
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ = (((\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[15]~32_combout\) # (\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[15]~33_combout\)))
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ = CARRY((\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[15]~32_combout\) # (\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[15]~33_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[15]~32_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[15]~33_combout\,
	datad => VCC,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	cout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\);

-- Location: LCCOMB_X29_Y25_N24
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & (((\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[16]~31_combout\) # 
-- (\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[16]~30_combout\)))) # (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & (!\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[16]~31_combout\ & 
-- (!\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[16]~30_combout\)))
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ = CARRY((!\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[16]~31_combout\ & (!\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[16]~30_combout\ & 
-- !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[16]~31_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[16]~30_combout\,
	datad => VCC,
	cin => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	cout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\);

-- Location: LCCOMB_X29_Y25_N26
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & (((\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[17]~28_combout\) # 
-- (\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[17]~29_combout\)))) # (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & ((((\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[17]~28_combout\) # 
-- (\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[17]~29_combout\)))))
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ = CARRY((!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & ((\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[17]~28_combout\) # 
-- (\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[17]~29_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[17]~28_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[17]~29_combout\,
	datad => VCC,
	cin => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	cout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\);

-- Location: LCCOMB_X29_Y25_N6
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[18]~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[18]~27_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ & !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[18]~27_combout\);

-- Location: LCCOMB_X29_Y25_N20
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[18]~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[18]~26_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \bloque_exceso|tiempo_extra\(6))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \bloque_exceso|tiempo_extra\(6),
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[18]~26_combout\);

-- Location: LCCOMB_X29_Y25_N28
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\ = CARRY((!\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[18]~27_combout\ & (!\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[18]~26_combout\ & 
-- !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[18]~27_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[18]~26_combout\,
	datad => VCC,
	cin => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\,
	cout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\);

-- Location: LCCOMB_X29_Y25_N30
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ = \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\);

-- Location: LCCOMB_X30_Y25_N26
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[23]~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[23]~34_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ & !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[23]~34_combout\);

-- Location: LCCOMB_X29_Y25_N18
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[23]~47\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[23]~47_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ 
-- & ((\bloque_exceso|tiempo_extra\(5)))) # (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datac => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|tiempo_extra\(5),
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[23]~47_combout\);

-- Location: LCCOMB_X29_Y25_N0
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[22]~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[22]~48_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ 
-- & ((\bloque_exceso|tiempo_extra\(4)))) # (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datac => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|tiempo_extra\(4),
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[22]~48_combout\);

-- Location: LCCOMB_X30_Y25_N16
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[22]~35\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[22]~35_combout\ = (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[22]~35_combout\);

-- Location: LCCOMB_X30_Y25_N30
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[21]~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[21]~36_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \bloque_exceso|tiempo_extra\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|tiempo_extra\(3),
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[21]~36_combout\);

-- Location: LCCOMB_X30_Y25_N20
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[21]~37\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[21]~37_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ & !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[21]~37_combout\);

-- Location: LCCOMB_X30_Y25_N12
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[20]~39\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[20]~39_combout\ = (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \bloque_exceso|tiempo_extra\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|tiempo_extra\(2),
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[20]~39_combout\);

-- Location: LCCOMB_X30_Y25_N18
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[20]~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[20]~38_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \bloque_exceso|tiempo_extra\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|tiempo_extra\(2),
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[20]~38_combout\);

-- Location: LCCOMB_X30_Y25_N0
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ = (((\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[20]~39_combout\) # (\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[20]~38_combout\)))
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ = CARRY((\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[20]~39_combout\) # (\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[20]~38_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[20]~39_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[20]~38_combout\,
	datad => VCC,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	cout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\);

-- Location: LCCOMB_X30_Y25_N2
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (((\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[21]~36_combout\) # 
-- (\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[21]~37_combout\)))) # (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (!\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[21]~36_combout\ & 
-- (!\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[21]~37_combout\)))
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ = CARRY((!\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[21]~36_combout\ & (!\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[21]~37_combout\ & 
-- !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[21]~36_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[21]~37_combout\,
	datad => VCC,
	cin => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	cout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\);

-- Location: LCCOMB_X30_Y25_N4
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & (((\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[22]~48_combout\) # 
-- (\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[22]~35_combout\)))) # (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((((\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[22]~48_combout\) # 
-- (\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[22]~35_combout\)))))
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ = CARRY((!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[22]~48_combout\) # 
-- (\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[22]~35_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[22]~48_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[22]~35_combout\,
	datad => VCC,
	cin => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	cout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\);

-- Location: LCCOMB_X30_Y25_N6
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ = CARRY((!\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[23]~34_combout\ & (!\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[23]~47_combout\ & 
-- !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[23]~34_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[23]~47_combout\,
	datad => VCC,
	cin => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\,
	cout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\);

-- Location: LCCOMB_X30_Y25_N8
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ = \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\);

-- Location: LCCOMB_X30_Y25_N10
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[28]~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[28]~46_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[22]~48_combout\) # 
-- ((!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[22]~48_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[28]~46_combout\);

-- Location: LCCOMB_X31_Y25_N4
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[28]~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[28]~40_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ & !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[28]~40_combout\);

-- Location: LCCOMB_X30_Y25_N14
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[27]~41\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[27]~41_combout\ = (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[27]~41_combout\);

-- Location: LCCOMB_X30_Y25_N28
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[27]~49\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[27]~49_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ 
-- & (\bloque_exceso|tiempo_extra\(3))) # (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|tiempo_extra\(3),
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	datac => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[27]~49_combout\);

-- Location: LCCOMB_X31_Y25_N30
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[26]~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[26]~42_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \bloque_exceso|tiempo_extra\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \bloque_exceso|tiempo_extra\(2),
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[26]~42_combout\);

-- Location: LCCOMB_X30_Y25_N24
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[26]~43\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[26]~43_combout\ = (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[26]~43_combout\);

-- Location: LCCOMB_X31_Y25_N16
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[25]~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[25]~44_combout\ = (\bloque_exceso|tiempo_extra\(1) & \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|tiempo_extra\(1),
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[25]~44_combout\);

-- Location: LCCOMB_X31_Y25_N20
\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[25]~45\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[25]~45_combout\ = (\bloque_exceso|tiempo_extra\(1) & !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_exceso|tiempo_extra\(1),
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[25]~45_combout\);

-- Location: LCCOMB_X31_Y25_N6
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1_cout\ = CARRY((\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[25]~44_combout\) # (\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[25]~45_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[25]~44_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[25]~45_combout\,
	datad => VCC,
	cout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1_cout\);

-- Location: LCCOMB_X31_Y25_N8
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3_cout\ = CARRY((!\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[26]~42_combout\ & (!\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[26]~43_combout\ & 
-- !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[26]~42_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[26]~43_combout\,
	datad => VCC,
	cin => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[1]~1_cout\,
	cout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3_cout\);

-- Location: LCCOMB_X31_Y25_N10
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5_cout\ = CARRY((!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3_cout\ & 
-- ((\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[27]~41_combout\) # (\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[27]~49_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[27]~41_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[27]~49_combout\,
	datad => VCC,
	cin => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[2]~3_cout\,
	cout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5_cout\);

-- Location: LCCOMB_X31_Y25_N12
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\ = CARRY((!\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[28]~46_combout\ & (!\bloque_exceso|Div0|auto_generated|divider|divider|StageOut[28]~40_combout\ & 
-- !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[28]~46_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|StageOut[28]~40_combout\,
	datad => VCC,
	cin => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[3]~5_cout\,
	cout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\);

-- Location: LCCOMB_X31_Y25_N14
\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\ = \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[4]~7_cout\,
	combout => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\);

-- Location: LCCOMB_X33_Y28_N28
\bloque_exceso|u_dec|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_dec|Mux6~0_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ $ 
-- (((\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\) # (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\))))) # 
-- (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110110010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \bloque_exceso|u_dec|Mux6~0_combout\);

-- Location: LCCOMB_X32_Y28_N4
\bloque_exceso|u_dec|Mux6~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_dec|Mux6~1_combout\ = (\bloque_exceso|u_dec|Mux6~0_combout\) # (!\bloque_menos35|limite35~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|limite35~q\,
	datad => \bloque_exceso|u_dec|Mux6~0_combout\,
	combout => \bloque_exceso|u_dec|Mux6~1_combout\);

-- Location: LCCOMB_X33_Y28_N10
\bloque_exceso|u_dec|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_dec|Mux5~0_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ $ (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)))) # 
-- (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & (((!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)) # 
-- (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001011100011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \bloque_exceso|u_dec|Mux5~0_combout\);

-- Location: LCCOMB_X33_Y28_N12
\bloque_exceso|u_dec|Mux5~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_dec|Mux5~1_combout\ = (\bloque_exceso|u_dec|Mux5~0_combout\) # (!\bloque_menos35|limite35~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|limite35~q\,
	datad => \bloque_exceso|u_dec|Mux5~0_combout\,
	combout => \bloque_exceso|u_dec|Mux5~1_combout\);

-- Location: LCCOMB_X33_Y28_N18
\bloque_exceso|u_dec|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_dec|Mux4~0_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & 
-- ((\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\) # (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)))) # 
-- (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011010100010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \bloque_exceso|u_dec|Mux4~0_combout\);

-- Location: LCCOMB_X33_Y28_N0
\bloque_exceso|u_dec|Mux4~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_dec|Mux4~1_combout\ = (\bloque_exceso|u_dec|Mux4~0_combout\) # (!\bloque_menos35|limite35~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|limite35~q\,
	datad => \bloque_exceso|u_dec|Mux4~0_combout\,
	combout => \bloque_exceso|u_dec|Mux4~1_combout\);

-- Location: LCCOMB_X33_Y28_N2
\bloque_exceso|u_dec|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_dec|Mux3~0_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ $ 
-- (((\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\) # (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\))))) # 
-- (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & (((!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)) # (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110110010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \bloque_exceso|u_dec|Mux3~0_combout\);

-- Location: LCCOMB_X33_Y28_N16
\bloque_exceso|u_dec|Mux3~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_dec|Mux3~1_combout\ = (\bloque_exceso|u_dec|Mux3~0_combout\) # (!\bloque_menos35|limite35~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|limite35~q\,
	datad => \bloque_exceso|u_dec|Mux3~0_combout\,
	combout => \bloque_exceso|u_dec|Mux3~1_combout\);

-- Location: LCCOMB_X33_Y28_N22
\bloque_exceso|u_dec|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_dec|Mux2~0_combout\ = ((\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & ((!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\))) # 
-- (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\))) # 
-- (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \bloque_exceso|u_dec|Mux2~0_combout\);

-- Location: LCCOMB_X33_Y28_N24
\bloque_exceso|u_dec|Mux2~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_dec|Mux2~1_combout\ = (\bloque_exceso|u_dec|Mux2~0_combout\) # (!\bloque_menos35|limite35~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|u_dec|Mux2~0_combout\,
	datac => \bloque_menos35|limite35~q\,
	combout => \bloque_exceso|u_dec|Mux2~1_combout\);

-- Location: LCCOMB_X33_Y28_N30
\bloque_exceso|u_dec|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_dec|Mux1~0_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (((\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & 
-- !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)) # (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\))) # 
-- (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (((!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & 
-- !\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\)) # (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011010110110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \bloque_exceso|u_dec|Mux1~0_combout\);

-- Location: LCCOMB_X33_Y28_N20
\bloque_exceso|u_dec|Mux1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_dec|Mux1~1_combout\ = (\bloque_exceso|u_dec|Mux1~0_combout\) # (!\bloque_menos35|limite35~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|u_dec|Mux1~0_combout\,
	datac => \bloque_menos35|limite35~q\,
	combout => \bloque_exceso|u_dec|Mux1~1_combout\);

-- Location: LCCOMB_X33_Y28_N26
\bloque_exceso|u_dec|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_dec|Mux0~0_combout\ = (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ $ 
-- ((\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)))) # (!\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & 
-- (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & ((\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\) # 
-- (\bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110101001101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datab => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_exceso|Div0|auto_generated|divider|divider|add_sub_6_result_int[5]~8_combout\,
	combout => \bloque_exceso|u_dec|Mux0~0_combout\);

-- Location: LCCOMB_X33_Y28_N4
\bloque_exceso|u_dec|Mux0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_exceso|u_dec|Mux0~1_combout\ = (!\bloque_menos35|limite35~q\) # (!\bloque_exceso|u_dec|Mux0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111101011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_exceso|u_dec|Mux0~0_combout\,
	datac => \bloque_menos35|limite35~q\,
	combout => \bloque_exceso|u_dec|Mux0~1_combout\);

-- Location: LCCOMB_X32_Y25_N14
\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ = \bloque_menos35|total_seg\(3) $ (VCC)
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ = CARRY(\bloque_menos35|total_seg\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|total_seg\(3),
	datad => VCC,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	cout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\);

-- Location: LCCOMB_X32_Y25_N16
\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ = (\bloque_menos35|total_seg\(4) & (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ & VCC)) # (!\bloque_menos35|total_seg\(4) & 
-- (!\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\))
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ = CARRY((!\bloque_menos35|total_seg\(4) & !\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|total_seg\(4),
	datad => VCC,
	cin => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	cout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\);

-- Location: LCCOMB_X32_Y25_N18
\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ = (\bloque_menos35|total_seg\(5) & (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ $ (GND))) # (!\bloque_menos35|total_seg\(5) & 
-- (!\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ & VCC))
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ = CARRY((\bloque_menos35|total_seg\(5) & !\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|total_seg\(5),
	datad => VCC,
	cin => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	cout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\);

-- Location: LCCOMB_X32_Y25_N20
\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ = !\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\);

-- Location: LCCOMB_X33_Y25_N4
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[21]~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[21]~24_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \bloque_menos35|total_seg\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datac => \bloque_menos35|total_seg\(5),
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[21]~24_combout\);

-- Location: LCCOMB_X32_Y25_N28
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[21]~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[21]~25_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ & 
-- !\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[21]~25_combout\);

-- Location: LCCOMB_X32_Y25_N30
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[20]~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[20]~27_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ & 
-- !\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[20]~27_combout\);

-- Location: LCCOMB_X32_Y25_N24
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[20]~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[20]~26_combout\ = (\bloque_menos35|total_seg\(4) & \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|total_seg\(4),
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[20]~26_combout\);

-- Location: LCCOMB_X33_Y26_N4
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[19]~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[19]~28_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \bloque_menos35|total_seg\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \bloque_menos35|total_seg\(3),
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[19]~28_combout\);

-- Location: LCCOMB_X32_Y25_N0
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[19]~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[19]~29_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ & 
-- !\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[19]~29_combout\);

-- Location: LCCOMB_X33_Y25_N6
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[18]~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[18]~30_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \bloque_menos35|total_seg\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \bloque_menos35|total_seg\(2),
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[18]~30_combout\);

-- Location: LCCOMB_X33_Y25_N0
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[18]~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[18]~31_combout\ = (!\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \bloque_menos35|total_seg\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \bloque_menos35|total_seg\(2),
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[18]~31_combout\);

-- Location: LCCOMB_X32_Y25_N2
\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ = (((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[18]~30_combout\) # (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[18]~31_combout\)))
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ = CARRY((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[18]~30_combout\) # (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[18]~31_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[18]~30_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[18]~31_combout\,
	datad => VCC,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	cout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\);

-- Location: LCCOMB_X32_Y25_N4
\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & (((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[19]~28_combout\) # 
-- (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[19]~29_combout\)))) # (!\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[19]~28_combout\ & 
-- (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[19]~29_combout\)))
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ = CARRY((!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[19]~28_combout\ & (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[19]~29_combout\ & 
-- !\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[19]~28_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[19]~29_combout\,
	datad => VCC,
	cin => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	cout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\);

-- Location: LCCOMB_X32_Y25_N6
\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & (((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[20]~27_combout\) # 
-- (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[20]~26_combout\)))) # (!\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & ((((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[20]~27_combout\) # 
-- (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[20]~26_combout\)))))
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ = CARRY((!\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & ((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[20]~27_combout\) # 
-- (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[20]~26_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[20]~27_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[20]~26_combout\,
	datad => VCC,
	cin => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	cout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\);

-- Location: LCCOMB_X32_Y25_N8
\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ & (((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[21]~24_combout\) # 
-- (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[21]~25_combout\)))) # (!\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ & (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[21]~24_combout\ & 
-- (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[21]~25_combout\)))
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ = CARRY((!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[21]~24_combout\ & (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[21]~25_combout\ & 
-- !\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[21]~24_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[21]~25_combout\,
	datad => VCC,
	cin => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\,
	cout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\);

-- Location: LCCOMB_X32_Y25_N10
\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ = \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\);

-- Location: LCCOMB_X28_Y25_N30
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[24]~33\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[24]~33_combout\ = (\bloque_menos35|total_seg\(1) & !\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|total_seg\(1),
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[24]~33_combout\);

-- Location: LCCOMB_X28_Y25_N4
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[24]~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[24]~32_combout\ = (\bloque_menos35|total_seg\(1) & \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|total_seg\(1),
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[24]~32_combout\);

-- Location: LCCOMB_X28_Y25_N18
\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\ = (((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[24]~33_combout\) # (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[24]~32_combout\)))
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ = CARRY((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[24]~33_combout\) # (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[24]~32_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[24]~33_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[24]~32_combout\,
	datad => VCC,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	cout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\);

-- Location: LCCOMB_X32_Y25_N26
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[28]~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[28]~42_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- ((\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & ((\bloque_menos35|total_seg\(5)))) # (!\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & 
-- (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datac => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	datad => \bloque_menos35|total_seg\(5),
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[28]~42_combout\);

-- Location: LCCOMB_X28_Y25_N8
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[28]~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[28]~34_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\ & 
-- !\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[4]~6_combout\,
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[28]~34_combout\);

-- Location: LCCOMB_X28_Y25_N6
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[27]~35\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[27]~35_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ & 
-- !\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[27]~35_combout\);

-- Location: LCCOMB_X32_Y25_N12
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[27]~43\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[27]~43_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- ((\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & ((\bloque_menos35|total_seg\(4)))) # (!\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & 
-- (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	datac => \bloque_menos35|total_seg\(4),
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[27]~43_combout\);

-- Location: LCCOMB_X32_Y25_N22
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~44_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- ((\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & ((\bloque_menos35|total_seg\(3)))) # (!\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & 
-- (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datac => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	datad => \bloque_menos35|total_seg\(3),
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~44_combout\);

-- Location: LCCOMB_X28_Y25_N16
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~36_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ & 
-- !\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~36_combout\);

-- Location: LCCOMB_X28_Y25_N14
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~37\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~37_combout\ = (\bloque_menos35|total_seg\(2) & \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|total_seg\(2),
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~37_combout\);

-- Location: LCCOMB_X28_Y25_N0
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~38_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ & 
-- !\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~38_combout\);

-- Location: LCCOMB_X28_Y25_N20
\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~37_combout\) # 
-- (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~38_combout\)))) # (!\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ & (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~37_combout\ & 
-- (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~38_combout\)))
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ = CARRY((!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~37_combout\ & (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~38_combout\ & 
-- !\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~37_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~38_combout\,
	datad => VCC,
	cin => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	cout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\);

-- Location: LCCOMB_X28_Y25_N22
\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & (((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~44_combout\) # 
-- (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~36_combout\)))) # (!\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~44_combout\) # 
-- (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~36_combout\)))))
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ = CARRY((!\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ & ((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~44_combout\) # 
-- (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~36_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~44_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~36_combout\,
	datad => VCC,
	cin => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	cout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\);

-- Location: LCCOMB_X28_Y25_N24
\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ = CARRY((!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[27]~35_combout\ & (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[27]~43_combout\ & 
-- !\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[27]~35_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[27]~43_combout\,
	datad => VCC,
	cin => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\,
	cout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\);

-- Location: LCCOMB_X28_Y25_N26
\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9_cout\ = CARRY((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[28]~42_combout\) # ((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[28]~34_combout\) # 
-- (!\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[28]~42_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[28]~34_combout\,
	datad => VCC,
	cin => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\,
	cout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9_cout\);

-- Location: LCCOMB_X28_Y25_N28
\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ = !\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[5]~9_cout\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\);

-- Location: LCCOMB_X28_Y25_N2
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\bloque_menos35|total_seg\(1)))) # 
-- (!\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[1]~0_combout\,
	datac => \bloque_menos35|total_seg\(1),
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\);

-- Location: LCCOMB_X28_Y25_N10
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & ((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~44_combout\) # 
-- ((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~36_combout\)))) # (!\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & 
-- (((\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~44_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[26]~36_combout\,
	datac => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[3]~4_combout\,
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\);

-- Location: LCCOMB_X28_Y25_N12
\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & (((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~38_combout\) # 
-- (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~37_combout\)))) # (!\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\ & 
-- (\bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[2]~2_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~38_combout\,
	datac => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[25]~37_combout\,
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|add_sub_5_result_int[6]~10_combout\,
	combout => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\);

-- Location: LCCOMB_X28_Y28_N24
\bloque_menos35|u_uni|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_uni|Mux6~0_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\ & (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\)) # 
-- (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\ & (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\ $ (((!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\ & 
-- \bloque_menos35|total_seg\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110110011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\,
	datac => \bloque_menos35|total_seg\(0),
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\,
	combout => \bloque_menos35|u_uni|Mux6~0_combout\);

-- Location: LCCOMB_X28_Y28_N22
\bloque_menos35|u_uni|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_uni|Mux5~0_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\ & ((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\) # 
-- ((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\)))) # (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\ & (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\ & 
-- (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\ $ (\bloque_menos35|total_seg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\,
	datac => \bloque_menos35|total_seg\(0),
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\,
	combout => \bloque_menos35|u_uni|Mux5~0_combout\);

-- Location: LCCOMB_X28_Y28_N4
\bloque_menos35|u_uni|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_uni|Mux4~0_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\ & (((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\)))) # 
-- (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\ & (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\ & ((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\) # 
-- (!\bloque_menos35|total_seg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\,
	datac => \bloque_menos35|total_seg\(0),
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\,
	combout => \bloque_menos35|u_uni|Mux4~0_combout\);

-- Location: LCCOMB_X28_Y28_N2
\bloque_menos35|u_uni|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_uni|Mux3~0_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\ & ((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\) # ((\bloque_menos35|total_seg\(0) & 
-- \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\)))) # (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\ & (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\ $ 
-- (((!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\ & \bloque_menos35|total_seg\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110110011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\,
	datac => \bloque_menos35|total_seg\(0),
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\,
	combout => \bloque_menos35|u_uni|Mux3~0_combout\);

-- Location: LCCOMB_X28_Y28_N20
\bloque_menos35|u_uni|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_uni|Mux2~0_combout\ = (\bloque_menos35|total_seg\(0)) # ((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\ & (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\)) # 
-- (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\ & ((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\,
	datac => \bloque_menos35|total_seg\(0),
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\,
	combout => \bloque_menos35|u_uni|Mux2~0_combout\);

-- Location: LCCOMB_X28_Y28_N10
\bloque_menos35|u_uni|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_uni|Mux1~0_combout\ = (\bloque_menos35|total_seg\(0) & ((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\) # (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\ $ 
-- (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\)))) # (!\bloque_menos35|total_seg\(0) & ((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\ & 
-- ((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\))) # (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\ & (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\,
	datac => \bloque_menos35|total_seg\(0),
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\,
	combout => \bloque_menos35|u_uni|Mux1~0_combout\);

-- Location: LCCOMB_X28_Y28_N12
\bloque_menos35|u_uni|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_uni|Mux0~0_combout\ = (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\ & (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\ & 
-- ((!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\) # (!\bloque_menos35|total_seg\(0))))) # (!\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\ & 
-- (\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\ $ (((\bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[31]~39_combout\,
	datab => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[33]~41_combout\,
	datac => \bloque_menos35|total_seg\(0),
	datad => \bloque_menos35|Mod0|auto_generated|divider|divider|StageOut[32]~40_combout\,
	combout => \bloque_menos35|u_uni|Mux0~0_combout\);

-- Location: LCCOMB_X31_Y27_N20
\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\ = \bloque_menos35|total_seg\(3) $ (VCC)
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ = CARRY(\bloque_menos35|total_seg\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|total_seg\(3),
	datad => VCC,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	cout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\);

-- Location: LCCOMB_X31_Y27_N22
\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\ = (\bloque_menos35|total_seg\(4) & (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\ & VCC)) # (!\bloque_menos35|total_seg\(4) & 
-- (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\))
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ = CARRY((!\bloque_menos35|total_seg\(4) & !\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|total_seg\(4),
	datad => VCC,
	cin => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~1\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	cout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\);

-- Location: LCCOMB_X31_Y27_N24
\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\ = (\bloque_menos35|total_seg\(5) & (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ $ (GND))) # (!\bloque_menos35|total_seg\(5) & 
-- (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\ & VCC))
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\ = CARRY((\bloque_menos35|total_seg\(5) & !\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|total_seg\(5),
	datad => VCC,
	cin => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~3\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	cout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\);

-- Location: LCCOMB_X31_Y27_N26
\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ = !\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~5\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\);

-- Location: LCCOMB_X31_Y27_N12
\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[18]~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[18]~17_combout\ = (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & 
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[3]~4_combout\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[18]~17_combout\);

-- Location: LCCOMB_X31_Y27_N18
\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[18]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[18]~16_combout\ = (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \bloque_menos35|total_seg\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \bloque_menos35|total_seg\(5),
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[18]~16_combout\);

-- Location: LCCOMB_X31_Y27_N30
\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[17]~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[17]~18_combout\ = (\bloque_menos35|total_seg\(4) & \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|total_seg\(4),
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[17]~18_combout\);

-- Location: LCCOMB_X31_Y27_N16
\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[17]~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[17]~19_combout\ = (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & 
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[17]~19_combout\);

-- Location: LCCOMB_X31_Y27_N10
\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[16]~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[16]~21_combout\ = (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & 
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[16]~21_combout\);

-- Location: LCCOMB_X30_Y27_N6
\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[16]~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[16]~20_combout\ = (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & \bloque_menos35|total_seg\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datad => \bloque_menos35|total_seg\(3),
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[16]~20_combout\);

-- Location: LCCOMB_X31_Y27_N14
\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[15]~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[15]~23_combout\ = (\bloque_menos35|total_seg\(2) & !\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|total_seg\(2),
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[15]~23_combout\);

-- Location: LCCOMB_X31_Y27_N28
\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[15]~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[15]~22_combout\ = (\bloque_menos35|total_seg\(2) & \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|total_seg\(2),
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[15]~22_combout\);

-- Location: LCCOMB_X31_Y27_N0
\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\ = (((\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[15]~23_combout\) # (\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[15]~22_combout\)))
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ = CARRY((\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[15]~23_combout\) # (\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[15]~22_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[15]~23_combout\,
	datab => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[15]~22_combout\,
	datad => VCC,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	cout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\);

-- Location: LCCOMB_X31_Y27_N2
\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\ = (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & (((\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[16]~21_combout\) # 
-- (\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[16]~20_combout\)))) # (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\ & (!\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[16]~21_combout\ & 
-- (!\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[16]~20_combout\)))
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ = CARRY((!\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[16]~21_combout\ & (!\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[16]~20_combout\ & 
-- !\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[16]~21_combout\,
	datab => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[16]~20_combout\,
	datad => VCC,
	cin => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~1\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	cout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\);

-- Location: LCCOMB_X31_Y27_N4
\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\ = (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & (((\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[17]~18_combout\) # 
-- (\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[17]~19_combout\)))) # (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & ((((\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[17]~18_combout\) # 
-- (\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[17]~19_combout\)))))
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\ = CARRY((!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\ & ((\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[17]~18_combout\) # 
-- (\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[17]~19_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[17]~18_combout\,
	datab => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[17]~19_combout\,
	datad => VCC,
	cin => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~3\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	cout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\);

-- Location: LCCOMB_X31_Y27_N6
\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\ = CARRY((!\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[18]~17_combout\ & (!\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[18]~16_combout\ & 
-- !\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[18]~17_combout\,
	datab => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[18]~16_combout\,
	datad => VCC,
	cin => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~5\,
	cout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\);

-- Location: LCCOMB_X31_Y27_N8
\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ = \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[4]~7_cout\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\);

-- Location: LCCOMB_X30_Y27_N24
\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[23]~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[23]~24_combout\ = (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[3]~4_combout\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[23]~24_combout\);

-- Location: LCCOMB_X30_Y27_N28
\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[23]~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[23]~30_combout\ = (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- ((\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & (\bloque_menos35|total_seg\(4))) # (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & 
-- ((\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|total_seg\(4),
	datab => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[2]~2_combout\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[23]~30_combout\);

-- Location: LCCOMB_X30_Y27_N26
\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[22]~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[22]~31_combout\ = (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- ((\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & (\bloque_menos35|total_seg\(3))) # (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & 
-- ((\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|total_seg\(3),
	datab => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[1]~0_combout\,
	datad => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[22]~31_combout\);

-- Location: LCCOMB_X30_Y27_N2
\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[22]~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[22]~25_combout\ = (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[2]~2_combout\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[22]~25_combout\);

-- Location: LCCOMB_X30_Y27_N20
\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[21]~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[21]~27_combout\ = (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[1]~0_combout\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[21]~27_combout\);

-- Location: LCCOMB_X30_Y27_N4
\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[21]~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[21]~26_combout\ = (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & \bloque_menos35|total_seg\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_menos35|total_seg\(2),
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[21]~26_combout\);

-- Location: LCCOMB_X30_Y27_N30
\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[20]~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[20]~28_combout\ = (\bloque_menos35|total_seg\(1) & \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|total_seg\(1),
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[20]~28_combout\);

-- Location: LCCOMB_X30_Y27_N8
\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[20]~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[20]~29_combout\ = (\bloque_menos35|total_seg\(1) & !\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|total_seg\(1),
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[20]~29_combout\);

-- Location: LCCOMB_X30_Y27_N10
\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1_cout\ = CARRY((\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[20]~28_combout\) # (\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[20]~29_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[20]~28_combout\,
	datab => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[20]~29_combout\,
	datad => VCC,
	cout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1_cout\);

-- Location: LCCOMB_X30_Y27_N12
\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3_cout\ = CARRY((!\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[21]~27_combout\ & (!\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[21]~26_combout\ & 
-- !\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[21]~27_combout\,
	datab => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[21]~26_combout\,
	datad => VCC,
	cin => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[1]~1_cout\,
	cout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3_cout\);

-- Location: LCCOMB_X30_Y27_N14
\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5_cout\ = CARRY((!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3_cout\ & 
-- ((\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[22]~31_combout\) # (\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[22]~25_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[22]~31_combout\,
	datab => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[22]~25_combout\,
	datad => VCC,
	cin => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[2]~3_cout\,
	cout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5_cout\);

-- Location: LCCOMB_X30_Y27_N16
\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\ = CARRY((!\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[23]~24_combout\ & (!\bloque_menos35|Div0|auto_generated|divider|divider|StageOut[23]~30_combout\ & 
-- !\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[23]~24_combout\,
	datab => \bloque_menos35|Div0|auto_generated|divider|divider|StageOut[23]~30_combout\,
	datad => VCC,
	cin => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[3]~5_cout\,
	cout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\);

-- Location: LCCOMB_X30_Y27_N18
\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ = \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[4]~7_cout\,
	combout => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\);

-- Location: LCCOMB_X27_Y27_N4
\bloque_menos35|u_dec|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_dec|Mux6~0_combout\ = (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ $ 
-- (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_menos35|u_dec|Mux6~0_combout\);

-- Location: LCCOMB_X27_Y27_N6
\bloque_menos35|u_dec|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_dec|Mux5~0_combout\ = (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\ & (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ $ 
-- (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_menos35|u_dec|Mux5~0_combout\);

-- Location: LCCOMB_X27_Y27_N12
\bloque_menos35|u_dec|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_dec|Mux4~0_combout\ = (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_menos35|u_dec|Mux4~0_combout\);

-- Location: LCCOMB_X27_Y27_N22
\bloque_menos35|u_dec|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_dec|Mux3~0_combout\ = (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- !\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)) # (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & 
-- (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ $ (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000010100101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_menos35|u_dec|Mux3~0_combout\);

-- Location: LCCOMB_X27_Y27_N20
\bloque_menos35|u_dec|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_dec|Mux2~0_combout\ = ((\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & !\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)) # 
-- (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_menos35|u_dec|Mux2~0_combout\);

-- Location: LCCOMB_X30_Y27_N22
\bloque_menos35|u_dec|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_dec|Mux1~0_combout\ = (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & 
-- \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)) # (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\ & 
-- ((\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\) # (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_menos35|u_dec|Mux1~0_combout\);

-- Location: LCCOMB_X27_Y27_N2
\bloque_menos35|u_dec|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_menos35|u_dec|Mux0~0_combout\ = (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\))) # 
-- (!\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\ & ((\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\) # 
-- (\bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_5_result_int[5]~8_combout\,
	datac => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_4_result_int[5]~8_combout\,
	datad => \bloque_menos35|Div0|auto_generated|divider|divider|add_sub_3_result_int[4]~6_combout\,
	combout => \bloque_menos35|u_dec|Mux0~0_combout\);

ww_led_alarma <= \led_alarma~output_o\;

ww_ledfelicitacion <= \ledfelicitacion~output_o\;

ww_seguni_exceso(0) <= \seguni_exceso[0]~output_o\;

ww_seguni_exceso(1) <= \seguni_exceso[1]~output_o\;

ww_seguni_exceso(2) <= \seguni_exceso[2]~output_o\;

ww_seguni_exceso(3) <= \seguni_exceso[3]~output_o\;

ww_seguni_exceso(4) <= \seguni_exceso[4]~output_o\;

ww_seguni_exceso(5) <= \seguni_exceso[5]~output_o\;

ww_seguni_exceso(6) <= \seguni_exceso[6]~output_o\;

ww_segdec_exceso(0) <= \segdec_exceso[0]~output_o\;

ww_segdec_exceso(1) <= \segdec_exceso[1]~output_o\;

ww_segdec_exceso(2) <= \segdec_exceso[2]~output_o\;

ww_segdec_exceso(3) <= \segdec_exceso[3]~output_o\;

ww_segdec_exceso(4) <= \segdec_exceso[4]~output_o\;

ww_segdec_exceso(5) <= \segdec_exceso[5]~output_o\;

ww_segdec_exceso(6) <= \segdec_exceso[6]~output_o\;

ww_seguni_menos35(0) <= \seguni_menos35[0]~output_o\;

ww_seguni_menos35(1) <= \seguni_menos35[1]~output_o\;

ww_seguni_menos35(2) <= \seguni_menos35[2]~output_o\;

ww_seguni_menos35(3) <= \seguni_menos35[3]~output_o\;

ww_seguni_menos35(4) <= \seguni_menos35[4]~output_o\;

ww_seguni_menos35(5) <= \seguni_menos35[5]~output_o\;

ww_seguni_menos35(6) <= \seguni_menos35[6]~output_o\;

ww_segdec_menos35(0) <= \segdec_menos35[0]~output_o\;

ww_segdec_menos35(1) <= \segdec_menos35[1]~output_o\;

ww_segdec_menos35(2) <= \segdec_menos35[2]~output_o\;

ww_segdec_menos35(3) <= \segdec_menos35[3]~output_o\;

ww_segdec_menos35(4) <= \segdec_menos35[4]~output_o\;

ww_segdec_menos35(5) <= \segdec_menos35[5]~output_o\;

ww_segdec_menos35(6) <= \segdec_menos35[6]~output_o\;
END structure;


