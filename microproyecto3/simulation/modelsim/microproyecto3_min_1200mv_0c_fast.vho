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

-- DATE "03/18/2026 12:21:37"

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

ENTITY 	microproyecto3 IS
    PORT (
	clk_pr : IN std_logic;
	boton : IN std_logic;
	seg_uni : BUFFER std_logic_vector(6 DOWNTO 0);
	seg_dec : BUFFER std_logic_vector(6 DOWNTO 0);
	seg_min : BUFFER std_logic_vector(7 DOWNTO 0)
	);
END microproyecto3;

-- Design Ports Information
-- seg_uni[0]	=>  Location: PIN_E11,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_uni[1]	=>  Location: PIN_F11,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_uni[2]	=>  Location: PIN_H12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_uni[3]	=>  Location: PIN_H13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_uni[4]	=>  Location: PIN_G12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_uni[5]	=>  Location: PIN_F12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_uni[6]	=>  Location: PIN_F13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_dec[0]	=>  Location: PIN_A13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_dec[1]	=>  Location: PIN_B13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_dec[2]	=>  Location: PIN_C13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_dec[3]	=>  Location: PIN_A14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_dec[4]	=>  Location: PIN_B14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_dec[5]	=>  Location: PIN_E14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_dec[6]	=>  Location: PIN_A15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_min[0]	=>  Location: PIN_D15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_min[1]	=>  Location: PIN_A16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_min[2]	=>  Location: PIN_B16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_min[3]	=>  Location: PIN_E15,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_min[4]	=>  Location: PIN_A17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_min[5]	=>  Location: PIN_B17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_min[6]	=>  Location: PIN_F14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- seg_min[7]	=>  Location: PIN_A18,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 8mA
-- clk_pr	=>  Location: PIN_G21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- boton	=>  Location: PIN_F1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default


ARCHITECTURE structure OF microproyecto3 IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk_pr : std_logic;
SIGNAL ww_boton : std_logic;
SIGNAL ww_seg_uni : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_seg_dec : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_seg_min : std_logic_vector(7 DOWNTO 0);
SIGNAL \comb~0clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \clk_pr~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \seg_uni[0]~output_o\ : std_logic;
SIGNAL \seg_uni[1]~output_o\ : std_logic;
SIGNAL \seg_uni[2]~output_o\ : std_logic;
SIGNAL \seg_uni[3]~output_o\ : std_logic;
SIGNAL \seg_uni[4]~output_o\ : std_logic;
SIGNAL \seg_uni[5]~output_o\ : std_logic;
SIGNAL \seg_uni[6]~output_o\ : std_logic;
SIGNAL \seg_dec[0]~output_o\ : std_logic;
SIGNAL \seg_dec[1]~output_o\ : std_logic;
SIGNAL \seg_dec[2]~output_o\ : std_logic;
SIGNAL \seg_dec[3]~output_o\ : std_logic;
SIGNAL \seg_dec[4]~output_o\ : std_logic;
SIGNAL \seg_dec[5]~output_o\ : std_logic;
SIGNAL \seg_dec[6]~output_o\ : std_logic;
SIGNAL \seg_min[0]~output_o\ : std_logic;
SIGNAL \seg_min[1]~output_o\ : std_logic;
SIGNAL \seg_min[2]~output_o\ : std_logic;
SIGNAL \seg_min[3]~output_o\ : std_logic;
SIGNAL \seg_min[4]~output_o\ : std_logic;
SIGNAL \seg_min[5]~output_o\ : std_logic;
SIGNAL \seg_min[6]~output_o\ : std_logic;
SIGNAL \seg_min[7]~output_o\ : std_logic;
SIGNAL \clk_pr~input_o\ : std_logic;
SIGNAL \clk_pr~inputclkctrl_outclk\ : std_logic;
SIGNAL \bloque_reloj|contador_i[0]~32_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[24]~81\ : std_logic;
SIGNAL \bloque_reloj|contador_i[25]~82_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[25]~83\ : std_logic;
SIGNAL \bloque_reloj|contador_i[26]~84_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[26]~85\ : std_logic;
SIGNAL \bloque_reloj|contador_i[27]~86_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[27]~87\ : std_logic;
SIGNAL \bloque_reloj|contador_i[28]~88_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[28]~89\ : std_logic;
SIGNAL \bloque_reloj|contador_i[29]~90_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[29]~91\ : std_logic;
SIGNAL \bloque_reloj|contador_i[30]~92_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[30]~93\ : std_logic;
SIGNAL \bloque_reloj|contador_i[31]~94_combout\ : std_logic;
SIGNAL \bloque_reloj|LessThan0~8_combout\ : std_logic;
SIGNAL \bloque_reloj|LessThan0~3_combout\ : std_logic;
SIGNAL \bloque_reloj|LessThan0~4_combout\ : std_logic;
SIGNAL \bloque_reloj|LessThan0~0_combout\ : std_logic;
SIGNAL \bloque_reloj|LessThan0~2_combout\ : std_logic;
SIGNAL \bloque_reloj|LessThan0~5_combout\ : std_logic;
SIGNAL \bloque_reloj|LessThan0~6_combout\ : std_logic;
SIGNAL \bloque_reloj|LessThan0~7_combout\ : std_logic;
SIGNAL \bloque_reloj|LessThan0~9_combout\ : std_logic;
SIGNAL \bloque_reloj|LessThan0~10_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[0]~33\ : std_logic;
SIGNAL \bloque_reloj|contador_i[1]~34_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[1]~35\ : std_logic;
SIGNAL \bloque_reloj|contador_i[2]~36_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[2]~37\ : std_logic;
SIGNAL \bloque_reloj|contador_i[3]~38_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[3]~39\ : std_logic;
SIGNAL \bloque_reloj|contador_i[4]~40_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[4]~41\ : std_logic;
SIGNAL \bloque_reloj|contador_i[5]~42_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[5]~43\ : std_logic;
SIGNAL \bloque_reloj|contador_i[6]~44_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[6]~45\ : std_logic;
SIGNAL \bloque_reloj|contador_i[7]~46_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[7]~47\ : std_logic;
SIGNAL \bloque_reloj|contador_i[8]~48_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[8]~49\ : std_logic;
SIGNAL \bloque_reloj|contador_i[9]~50_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[9]~51\ : std_logic;
SIGNAL \bloque_reloj|contador_i[10]~52_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[10]~53\ : std_logic;
SIGNAL \bloque_reloj|contador_i[11]~54_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[11]~55\ : std_logic;
SIGNAL \bloque_reloj|contador_i[12]~56_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[12]~57\ : std_logic;
SIGNAL \bloque_reloj|contador_i[13]~58_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[13]~59\ : std_logic;
SIGNAL \bloque_reloj|contador_i[14]~60_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[14]~61\ : std_logic;
SIGNAL \bloque_reloj|contador_i[15]~62_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[15]~63\ : std_logic;
SIGNAL \bloque_reloj|contador_i[16]~64_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[16]~65\ : std_logic;
SIGNAL \bloque_reloj|contador_i[17]~66_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[17]~67\ : std_logic;
SIGNAL \bloque_reloj|contador_i[18]~68_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[18]~69\ : std_logic;
SIGNAL \bloque_reloj|contador_i[19]~70_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[19]~71\ : std_logic;
SIGNAL \bloque_reloj|contador_i[20]~72_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[20]~73\ : std_logic;
SIGNAL \bloque_reloj|contador_i[21]~74_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[21]~75\ : std_logic;
SIGNAL \bloque_reloj|contador_i[22]~76_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[22]~77\ : std_logic;
SIGNAL \bloque_reloj|contador_i[23]~78_combout\ : std_logic;
SIGNAL \bloque_reloj|contador_i[23]~79\ : std_logic;
SIGNAL \bloque_reloj|contador_i[24]~80_combout\ : std_logic;
SIGNAL \bloque_reloj|LessThan0~1_combout\ : std_logic;
SIGNAL \bloque_reloj|clk_aux~0_combout\ : std_logic;
SIGNAL \bloque_reloj|clk_aux~feeder_combout\ : std_logic;
SIGNAL \bloque_reloj|clk_aux~q\ : std_logic;
SIGNAL \boton~input_o\ : std_logic;
SIGNAL \btn_reg0~0_combout\ : std_logic;
SIGNAL \btn_reg0~q\ : std_logic;
SIGNAL \btn_reg1~q\ : std_logic;
SIGNAL \btn_old~feeder_combout\ : std_logic;
SIGNAL \btn_old~q\ : std_logic;
SIGNAL \tiempo_press[0]~27_combout\ : std_logic;
SIGNAL \tiempo_press[2]~79_combout\ : std_logic;
SIGNAL \tiempo_press[0]~28\ : std_logic;
SIGNAL \tiempo_press[1]~29_combout\ : std_logic;
SIGNAL \tiempo_press[1]~30\ : std_logic;
SIGNAL \tiempo_press[2]~31_combout\ : std_logic;
SIGNAL \tiempo_press[2]~32\ : std_logic;
SIGNAL \tiempo_press[3]~33_combout\ : std_logic;
SIGNAL \tiempo_press[3]~34\ : std_logic;
SIGNAL \tiempo_press[4]~35_combout\ : std_logic;
SIGNAL \tiempo_press[4]~36\ : std_logic;
SIGNAL \tiempo_press[5]~37_combout\ : std_logic;
SIGNAL \tiempo_press[5]~38\ : std_logic;
SIGNAL \tiempo_press[6]~39_combout\ : std_logic;
SIGNAL \tiempo_press[6]~40\ : std_logic;
SIGNAL \tiempo_press[7]~41_combout\ : std_logic;
SIGNAL \tiempo_press[7]~42\ : std_logic;
SIGNAL \tiempo_press[8]~43_combout\ : std_logic;
SIGNAL \tiempo_press[8]~44\ : std_logic;
SIGNAL \tiempo_press[9]~45_combout\ : std_logic;
SIGNAL \tiempo_press[9]~46\ : std_logic;
SIGNAL \tiempo_press[10]~47_combout\ : std_logic;
SIGNAL \tiempo_press[10]~48\ : std_logic;
SIGNAL \tiempo_press[11]~49_combout\ : std_logic;
SIGNAL \tiempo_press[11]~50\ : std_logic;
SIGNAL \tiempo_press[12]~51_combout\ : std_logic;
SIGNAL \tiempo_press[12]~52\ : std_logic;
SIGNAL \tiempo_press[13]~53_combout\ : std_logic;
SIGNAL \tiempo_press[13]~54\ : std_logic;
SIGNAL \tiempo_press[14]~55_combout\ : std_logic;
SIGNAL \tiempo_press[14]~56\ : std_logic;
SIGNAL \tiempo_press[15]~57_combout\ : std_logic;
SIGNAL \tiempo_press[15]~feeder_combout\ : std_logic;
SIGNAL \tiempo_press[15]~58\ : std_logic;
SIGNAL \tiempo_press[16]~59_combout\ : std_logic;
SIGNAL \tiempo_press[16]~60\ : std_logic;
SIGNAL \tiempo_press[17]~61_combout\ : std_logic;
SIGNAL \tiempo_press[17]~62\ : std_logic;
SIGNAL \tiempo_press[18]~63_combout\ : std_logic;
SIGNAL \tiempo_press[18]~64\ : std_logic;
SIGNAL \tiempo_press[19]~65_combout\ : std_logic;
SIGNAL \tiempo_press[19]~66\ : std_logic;
SIGNAL \tiempo_press[20]~67_combout\ : std_logic;
SIGNAL \tiempo_press[20]~68\ : std_logic;
SIGNAL \tiempo_press[21]~69_combout\ : std_logic;
SIGNAL \tiempo_press[21]~70\ : std_logic;
SIGNAL \tiempo_press[22]~71_combout\ : std_logic;
SIGNAL \tiempo_press[22]~72\ : std_logic;
SIGNAL \tiempo_press[23]~73_combout\ : std_logic;
SIGNAL \tiempo_press[23]~74\ : std_logic;
SIGNAL \tiempo_press[24]~75_combout\ : std_logic;
SIGNAL \tiempo_press[24]~76\ : std_logic;
SIGNAL \tiempo_press[25]~77_combout\ : std_logic;
SIGNAL \tiempo_press[25]~78\ : std_logic;
SIGNAL \tiempo_press[26]~80_combout\ : std_logic;
SIGNAL \LessThan1~3_combout\ : std_logic;
SIGNAL \LessThan1~2_combout\ : std_logic;
SIGNAL \LessThan1~4_combout\ : std_logic;
SIGNAL \LessThan1~5_combout\ : std_logic;
SIGNAL \LessThan1~0_combout\ : std_logic;
SIGNAL \LessThan1~1_combout\ : std_logic;
SIGNAL \LessThan1~6_combout\ : std_logic;
SIGNAL \LessThan1~7_combout\ : std_logic;
SIGNAL \reset_largo~0_combout\ : std_logic;
SIGNAL \reset_largo~q\ : std_logic;
SIGNAL \contando~0_combout\ : std_logic;
SIGNAL \contando~1_combout\ : std_logic;
SIGNAL \contando~q\ : std_logic;
SIGNAL \comb~0_combout\ : std_logic;
SIGNAL \comb~0clkctrl_outclk\ : std_logic;
SIGNAL \bloque_conteo|u_reg[0]~3_combout\ : std_logic;
SIGNAL \reset_n_cnt~0_combout\ : std_logic;
SIGNAL \reset_n_cnt~q\ : std_logic;
SIGNAL \bloque_conteo|u_reg~2_combout\ : std_logic;
SIGNAL \bloque_conteo|u_reg~0_combout\ : std_logic;
SIGNAL \bloque_conteo|u_reg[2]~1_combout\ : std_logic;
SIGNAL \disp_unidades|Mux6~0_combout\ : std_logic;
SIGNAL \disp_unidades|Mux5~0_combout\ : std_logic;
SIGNAL \disp_unidades|Mux4~0_combout\ : std_logic;
SIGNAL \disp_unidades|Mux3~0_combout\ : std_logic;
SIGNAL \disp_unidades|Mux2~0_combout\ : std_logic;
SIGNAL \disp_unidades|Mux1~0_combout\ : std_logic;
SIGNAL \disp_unidades|Mux0~0_combout\ : std_logic;
SIGNAL \bloque_conteo|d_reg[0]~2_combout\ : std_logic;
SIGNAL \bloque_conteo|Equal0~0_combout\ : std_logic;
SIGNAL \bloque_conteo|d_reg~1_combout\ : std_logic;
SIGNAL \bloque_conteo|d_reg~0_combout\ : std_logic;
SIGNAL \disp_decenas|Mux6~0_combout\ : std_logic;
SIGNAL \disp_decenas|Mux5~0_combout\ : std_logic;
SIGNAL \disp_decenas|Mux4~0_combout\ : std_logic;
SIGNAL \disp_decenas|Mux3~0_combout\ : std_logic;
SIGNAL \disp_decenas|Mux2~0_combout\ : std_logic;
SIGNAL \disp_decenas|Mux1~0_combout\ : std_logic;
SIGNAL \disp_decenas|Mux0~0_combout\ : std_logic;
SIGNAL \bloque_conteo|m_reg[0]~4_combout\ : std_logic;
SIGNAL \bloque_conteo|m_reg[0]~0_combout\ : std_logic;
SIGNAL \bloque_conteo|m_reg~3_combout\ : std_logic;
SIGNAL \bloque_conteo|m_reg~1_combout\ : std_logic;
SIGNAL \bloque_conteo|m_reg[2]~2_combout\ : std_logic;
SIGNAL \disp_minutos|Mux6~0_combout\ : std_logic;
SIGNAL \disp_minutos|Mux5~0_combout\ : std_logic;
SIGNAL \disp_minutos|Mux4~0_combout\ : std_logic;
SIGNAL \disp_minutos|Mux3~0_combout\ : std_logic;
SIGNAL \disp_minutos|Mux2~0_combout\ : std_logic;
SIGNAL \disp_minutos|Mux1~0_combout\ : std_logic;
SIGNAL \disp_minutos|Mux0~0_combout\ : std_logic;
SIGNAL tiempo_press : std_logic_vector(26 DOWNTO 0);
SIGNAL \bloque_reloj|contador_i\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \bloque_conteo|u_reg\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \bloque_conteo|m_reg\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \bloque_conteo|d_reg\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \ALT_INV_btn_reg1~q\ : std_logic;
SIGNAL \ALT_INV_reset_n_cnt~q\ : std_logic;
SIGNAL \disp_minutos|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \disp_unidades|ALT_INV_Mux0~0_combout\ : std_logic;

BEGIN

ww_clk_pr <= clk_pr;
ww_boton <= boton;
seg_uni <= ww_seg_uni;
seg_dec <= ww_seg_dec;
seg_min <= ww_seg_min;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\comb~0clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \comb~0_combout\);

\clk_pr~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk_pr~input_o\);
\ALT_INV_btn_reg1~q\ <= NOT \btn_reg1~q\;
\ALT_INV_reset_n_cnt~q\ <= NOT \reset_n_cnt~q\;
\disp_minutos|ALT_INV_Mux0~0_combout\ <= NOT \disp_minutos|Mux0~0_combout\;
\disp_unidades|ALT_INV_Mux0~0_combout\ <= NOT \disp_unidades|Mux0~0_combout\;

-- Location: IOOBUF_X21_Y29_N23
\seg_uni[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_unidades|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \seg_uni[0]~output_o\);

-- Location: IOOBUF_X21_Y29_N30
\seg_uni[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_unidades|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \seg_uni[1]~output_o\);

-- Location: IOOBUF_X26_Y29_N2
\seg_uni[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_unidades|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \seg_uni[2]~output_o\);

-- Location: IOOBUF_X28_Y29_N30
\seg_uni[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_unidades|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \seg_uni[3]~output_o\);

-- Location: IOOBUF_X26_Y29_N9
\seg_uni[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_unidades|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \seg_uni[4]~output_o\);

-- Location: IOOBUF_X28_Y29_N23
\seg_uni[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_unidades|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \seg_uni[5]~output_o\);

-- Location: IOOBUF_X26_Y29_N16
\seg_uni[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_unidades|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \seg_uni[6]~output_o\);

-- Location: IOOBUF_X21_Y29_N2
\seg_dec[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_decenas|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \seg_dec[0]~output_o\);

-- Location: IOOBUF_X21_Y29_N9
\seg_dec[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_decenas|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \seg_dec[1]~output_o\);

-- Location: IOOBUF_X23_Y29_N2
\seg_dec[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_decenas|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \seg_dec[2]~output_o\);

-- Location: IOOBUF_X23_Y29_N23
\seg_dec[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_decenas|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \seg_dec[3]~output_o\);

-- Location: IOOBUF_X23_Y29_N30
\seg_dec[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_decenas|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \seg_dec[4]~output_o\);

-- Location: IOOBUF_X28_Y29_N16
\seg_dec[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_decenas|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \seg_dec[5]~output_o\);

-- Location: IOOBUF_X26_Y29_N23
\seg_dec[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_decenas|Mux0~0_combout\,
	devoe => ww_devoe,
	o => \seg_dec[6]~output_o\);

-- Location: IOOBUF_X32_Y29_N30
\seg_min[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_minutos|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \seg_min[0]~output_o\);

-- Location: IOOBUF_X30_Y29_N30
\seg_min[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_minutos|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \seg_min[1]~output_o\);

-- Location: IOOBUF_X28_Y29_N2
\seg_min[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_minutos|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \seg_min[2]~output_o\);

-- Location: IOOBUF_X30_Y29_N2
\seg_min[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_minutos|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \seg_min[3]~output_o\);

-- Location: IOOBUF_X30_Y29_N16
\seg_min[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_minutos|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \seg_min[4]~output_o\);

-- Location: IOOBUF_X30_Y29_N23
\seg_min[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_minutos|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \seg_min[5]~output_o\);

-- Location: IOOBUF_X37_Y29_N2
\seg_min[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \disp_minutos|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \seg_min[6]~output_o\);

-- Location: IOOBUF_X32_Y29_N16
\seg_min[7]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \seg_min[7]~output_o\);

-- Location: IOIBUF_X41_Y15_N1
\clk_pr~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk_pr,
	o => \clk_pr~input_o\);

-- Location: CLKCTRL_G9
\clk_pr~inputclkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk_pr~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk_pr~inputclkctrl_outclk\);

-- Location: LCCOMB_X23_Y19_N0
\bloque_reloj|contador_i[0]~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[0]~32_combout\ = \bloque_reloj|contador_i\(0) $ (VCC)
-- \bloque_reloj|contador_i[0]~33\ = CARRY(\bloque_reloj|contador_i\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(0),
	datad => VCC,
	combout => \bloque_reloj|contador_i[0]~32_combout\,
	cout => \bloque_reloj|contador_i[0]~33\);

-- Location: LCCOMB_X23_Y18_N16
\bloque_reloj|contador_i[24]~80\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[24]~80_combout\ = (\bloque_reloj|contador_i\(24) & (\bloque_reloj|contador_i[23]~79\ $ (GND))) # (!\bloque_reloj|contador_i\(24) & (!\bloque_reloj|contador_i[23]~79\ & VCC))
-- \bloque_reloj|contador_i[24]~81\ = CARRY((\bloque_reloj|contador_i\(24) & !\bloque_reloj|contador_i[23]~79\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(24),
	datad => VCC,
	cin => \bloque_reloj|contador_i[23]~79\,
	combout => \bloque_reloj|contador_i[24]~80_combout\,
	cout => \bloque_reloj|contador_i[24]~81\);

-- Location: LCCOMB_X23_Y18_N18
\bloque_reloj|contador_i[25]~82\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[25]~82_combout\ = (\bloque_reloj|contador_i\(25) & (!\bloque_reloj|contador_i[24]~81\)) # (!\bloque_reloj|contador_i\(25) & ((\bloque_reloj|contador_i[24]~81\) # (GND)))
-- \bloque_reloj|contador_i[25]~83\ = CARRY((!\bloque_reloj|contador_i[24]~81\) # (!\bloque_reloj|contador_i\(25)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(25),
	datad => VCC,
	cin => \bloque_reloj|contador_i[24]~81\,
	combout => \bloque_reloj|contador_i[25]~82_combout\,
	cout => \bloque_reloj|contador_i[25]~83\);

-- Location: FF_X23_Y18_N19
\bloque_reloj|contador_i[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[25]~82_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(25));

-- Location: LCCOMB_X23_Y18_N20
\bloque_reloj|contador_i[26]~84\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[26]~84_combout\ = (\bloque_reloj|contador_i\(26) & (\bloque_reloj|contador_i[25]~83\ $ (GND))) # (!\bloque_reloj|contador_i\(26) & (!\bloque_reloj|contador_i[25]~83\ & VCC))
-- \bloque_reloj|contador_i[26]~85\ = CARRY((\bloque_reloj|contador_i\(26) & !\bloque_reloj|contador_i[25]~83\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(26),
	datad => VCC,
	cin => \bloque_reloj|contador_i[25]~83\,
	combout => \bloque_reloj|contador_i[26]~84_combout\,
	cout => \bloque_reloj|contador_i[26]~85\);

-- Location: FF_X23_Y18_N21
\bloque_reloj|contador_i[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[26]~84_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(26));

-- Location: LCCOMB_X23_Y18_N22
\bloque_reloj|contador_i[27]~86\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[27]~86_combout\ = (\bloque_reloj|contador_i\(27) & (!\bloque_reloj|contador_i[26]~85\)) # (!\bloque_reloj|contador_i\(27) & ((\bloque_reloj|contador_i[26]~85\) # (GND)))
-- \bloque_reloj|contador_i[27]~87\ = CARRY((!\bloque_reloj|contador_i[26]~85\) # (!\bloque_reloj|contador_i\(27)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(27),
	datad => VCC,
	cin => \bloque_reloj|contador_i[26]~85\,
	combout => \bloque_reloj|contador_i[27]~86_combout\,
	cout => \bloque_reloj|contador_i[27]~87\);

-- Location: FF_X23_Y18_N23
\bloque_reloj|contador_i[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[27]~86_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(27));

-- Location: LCCOMB_X23_Y18_N24
\bloque_reloj|contador_i[28]~88\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[28]~88_combout\ = (\bloque_reloj|contador_i\(28) & (\bloque_reloj|contador_i[27]~87\ $ (GND))) # (!\bloque_reloj|contador_i\(28) & (!\bloque_reloj|contador_i[27]~87\ & VCC))
-- \bloque_reloj|contador_i[28]~89\ = CARRY((\bloque_reloj|contador_i\(28) & !\bloque_reloj|contador_i[27]~87\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(28),
	datad => VCC,
	cin => \bloque_reloj|contador_i[27]~87\,
	combout => \bloque_reloj|contador_i[28]~88_combout\,
	cout => \bloque_reloj|contador_i[28]~89\);

-- Location: FF_X23_Y18_N25
\bloque_reloj|contador_i[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[28]~88_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(28));

-- Location: LCCOMB_X23_Y18_N26
\bloque_reloj|contador_i[29]~90\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[29]~90_combout\ = (\bloque_reloj|contador_i\(29) & (!\bloque_reloj|contador_i[28]~89\)) # (!\bloque_reloj|contador_i\(29) & ((\bloque_reloj|contador_i[28]~89\) # (GND)))
-- \bloque_reloj|contador_i[29]~91\ = CARRY((!\bloque_reloj|contador_i[28]~89\) # (!\bloque_reloj|contador_i\(29)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(29),
	datad => VCC,
	cin => \bloque_reloj|contador_i[28]~89\,
	combout => \bloque_reloj|contador_i[29]~90_combout\,
	cout => \bloque_reloj|contador_i[29]~91\);

-- Location: FF_X23_Y18_N27
\bloque_reloj|contador_i[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[29]~90_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(29));

-- Location: LCCOMB_X23_Y18_N28
\bloque_reloj|contador_i[30]~92\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[30]~92_combout\ = (\bloque_reloj|contador_i\(30) & (\bloque_reloj|contador_i[29]~91\ $ (GND))) # (!\bloque_reloj|contador_i\(30) & (!\bloque_reloj|contador_i[29]~91\ & VCC))
-- \bloque_reloj|contador_i[30]~93\ = CARRY((\bloque_reloj|contador_i\(30) & !\bloque_reloj|contador_i[29]~91\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(30),
	datad => VCC,
	cin => \bloque_reloj|contador_i[29]~91\,
	combout => \bloque_reloj|contador_i[30]~92_combout\,
	cout => \bloque_reloj|contador_i[30]~93\);

-- Location: FF_X23_Y18_N29
\bloque_reloj|contador_i[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[30]~92_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(30));

-- Location: LCCOMB_X23_Y18_N30
\bloque_reloj|contador_i[31]~94\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[31]~94_combout\ = \bloque_reloj|contador_i\(31) $ (\bloque_reloj|contador_i[30]~93\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(31),
	cin => \bloque_reloj|contador_i[30]~93\,
	combout => \bloque_reloj|contador_i[31]~94_combout\);

-- Location: FF_X23_Y18_N31
\bloque_reloj|contador_i[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[31]~94_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(31));

-- Location: LCCOMB_X24_Y18_N10
\bloque_reloj|LessThan0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|LessThan0~8_combout\ = (!\bloque_reloj|contador_i\(17) & !\bloque_reloj|contador_i\(15))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(17),
	datad => \bloque_reloj|contador_i\(15),
	combout => \bloque_reloj|LessThan0~8_combout\);

-- Location: LCCOMB_X24_Y18_N24
\bloque_reloj|LessThan0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|LessThan0~3_combout\ = (((!\bloque_reloj|contador_i\(17) & !\bloque_reloj|contador_i\(16))) # (!\bloque_reloj|contador_i\(18))) # (!\bloque_reloj|contador_i\(19))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(17),
	datab => \bloque_reloj|contador_i\(19),
	datac => \bloque_reloj|contador_i\(18),
	datad => \bloque_reloj|contador_i\(16),
	combout => \bloque_reloj|LessThan0~3_combout\);

-- Location: LCCOMB_X24_Y18_N18
\bloque_reloj|LessThan0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|LessThan0~4_combout\ = (((\bloque_reloj|LessThan0~3_combout\) # (!\bloque_reloj|contador_i\(21))) # (!\bloque_reloj|contador_i\(22))) # (!\bloque_reloj|contador_i\(20))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(20),
	datab => \bloque_reloj|contador_i\(22),
	datac => \bloque_reloj|contador_i\(21),
	datad => \bloque_reloj|LessThan0~3_combout\,
	combout => \bloque_reloj|LessThan0~4_combout\);

-- Location: LCCOMB_X24_Y18_N6
\bloque_reloj|LessThan0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|LessThan0~0_combout\ = (!\bloque_reloj|contador_i\(28) & (!\bloque_reloj|contador_i\(27) & (!\bloque_reloj|contador_i\(25) & !\bloque_reloj|contador_i\(26))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(28),
	datab => \bloque_reloj|contador_i\(27),
	datac => \bloque_reloj|contador_i\(25),
	datad => \bloque_reloj|contador_i\(26),
	combout => \bloque_reloj|LessThan0~0_combout\);

-- Location: LCCOMB_X24_Y18_N8
\bloque_reloj|LessThan0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|LessThan0~2_combout\ = (!\bloque_reloj|contador_i\(29) & (!\bloque_reloj|contador_i\(30) & (!\bloque_reloj|contador_i\(23) & \bloque_reloj|LessThan0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(29),
	datab => \bloque_reloj|contador_i\(30),
	datac => \bloque_reloj|contador_i\(23),
	datad => \bloque_reloj|LessThan0~0_combout\,
	combout => \bloque_reloj|LessThan0~2_combout\);

-- Location: LCCOMB_X24_Y18_N22
\bloque_reloj|LessThan0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|LessThan0~5_combout\ = (((!\bloque_reloj|contador_i\(14)) # (!\bloque_reloj|contador_i\(12))) # (!\bloque_reloj|contador_i\(11))) # (!\bloque_reloj|contador_i\(13))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(13),
	datab => \bloque_reloj|contador_i\(11),
	datac => \bloque_reloj|contador_i\(12),
	datad => \bloque_reloj|contador_i\(14),
	combout => \bloque_reloj|LessThan0~5_combout\);

-- Location: LCCOMB_X24_Y18_N20
\bloque_reloj|LessThan0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|LessThan0~6_combout\ = (!\bloque_reloj|contador_i\(6) & (!\bloque_reloj|contador_i\(7) & (!\bloque_reloj|contador_i\(8) & !\bloque_reloj|contador_i\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(6),
	datab => \bloque_reloj|contador_i\(7),
	datac => \bloque_reloj|contador_i\(8),
	datad => \bloque_reloj|contador_i\(9),
	combout => \bloque_reloj|LessThan0~6_combout\);

-- Location: LCCOMB_X24_Y18_N12
\bloque_reloj|LessThan0~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|LessThan0~7_combout\ = (\bloque_reloj|LessThan0~5_combout\) # ((!\bloque_reloj|contador_i\(10) & \bloque_reloj|LessThan0~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|LessThan0~5_combout\,
	datac => \bloque_reloj|contador_i\(10),
	datad => \bloque_reloj|LessThan0~6_combout\,
	combout => \bloque_reloj|LessThan0~7_combout\);

-- Location: LCCOMB_X24_Y18_N28
\bloque_reloj|LessThan0~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|LessThan0~9_combout\ = (\bloque_reloj|LessThan0~2_combout\ & ((\bloque_reloj|LessThan0~4_combout\) # ((\bloque_reloj|LessThan0~8_combout\ & \bloque_reloj|LessThan0~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|LessThan0~8_combout\,
	datab => \bloque_reloj|LessThan0~4_combout\,
	datac => \bloque_reloj|LessThan0~2_combout\,
	datad => \bloque_reloj|LessThan0~7_combout\,
	combout => \bloque_reloj|LessThan0~9_combout\);

-- Location: LCCOMB_X24_Y18_N0
\bloque_reloj|LessThan0~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|LessThan0~10_combout\ = (!\bloque_reloj|contador_i\(31) & (!\bloque_reloj|LessThan0~1_combout\ & !\bloque_reloj|LessThan0~9_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(31),
	datac => \bloque_reloj|LessThan0~1_combout\,
	datad => \bloque_reloj|LessThan0~9_combout\,
	combout => \bloque_reloj|LessThan0~10_combout\);

-- Location: FF_X23_Y19_N1
\bloque_reloj|contador_i[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[0]~32_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(0));

-- Location: LCCOMB_X23_Y19_N2
\bloque_reloj|contador_i[1]~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[1]~34_combout\ = (\bloque_reloj|contador_i\(1) & (!\bloque_reloj|contador_i[0]~33\)) # (!\bloque_reloj|contador_i\(1) & ((\bloque_reloj|contador_i[0]~33\) # (GND)))
-- \bloque_reloj|contador_i[1]~35\ = CARRY((!\bloque_reloj|contador_i[0]~33\) # (!\bloque_reloj|contador_i\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(1),
	datad => VCC,
	cin => \bloque_reloj|contador_i[0]~33\,
	combout => \bloque_reloj|contador_i[1]~34_combout\,
	cout => \bloque_reloj|contador_i[1]~35\);

-- Location: FF_X23_Y19_N3
\bloque_reloj|contador_i[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[1]~34_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(1));

-- Location: LCCOMB_X23_Y19_N4
\bloque_reloj|contador_i[2]~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[2]~36_combout\ = (\bloque_reloj|contador_i\(2) & (\bloque_reloj|contador_i[1]~35\ $ (GND))) # (!\bloque_reloj|contador_i\(2) & (!\bloque_reloj|contador_i[1]~35\ & VCC))
-- \bloque_reloj|contador_i[2]~37\ = CARRY((\bloque_reloj|contador_i\(2) & !\bloque_reloj|contador_i[1]~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(2),
	datad => VCC,
	cin => \bloque_reloj|contador_i[1]~35\,
	combout => \bloque_reloj|contador_i[2]~36_combout\,
	cout => \bloque_reloj|contador_i[2]~37\);

-- Location: FF_X23_Y19_N5
\bloque_reloj|contador_i[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[2]~36_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(2));

-- Location: LCCOMB_X23_Y19_N6
\bloque_reloj|contador_i[3]~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[3]~38_combout\ = (\bloque_reloj|contador_i\(3) & (!\bloque_reloj|contador_i[2]~37\)) # (!\bloque_reloj|contador_i\(3) & ((\bloque_reloj|contador_i[2]~37\) # (GND)))
-- \bloque_reloj|contador_i[3]~39\ = CARRY((!\bloque_reloj|contador_i[2]~37\) # (!\bloque_reloj|contador_i\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(3),
	datad => VCC,
	cin => \bloque_reloj|contador_i[2]~37\,
	combout => \bloque_reloj|contador_i[3]~38_combout\,
	cout => \bloque_reloj|contador_i[3]~39\);

-- Location: FF_X23_Y19_N7
\bloque_reloj|contador_i[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[3]~38_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(3));

-- Location: LCCOMB_X23_Y19_N8
\bloque_reloj|contador_i[4]~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[4]~40_combout\ = (\bloque_reloj|contador_i\(4) & (\bloque_reloj|contador_i[3]~39\ $ (GND))) # (!\bloque_reloj|contador_i\(4) & (!\bloque_reloj|contador_i[3]~39\ & VCC))
-- \bloque_reloj|contador_i[4]~41\ = CARRY((\bloque_reloj|contador_i\(4) & !\bloque_reloj|contador_i[3]~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(4),
	datad => VCC,
	cin => \bloque_reloj|contador_i[3]~39\,
	combout => \bloque_reloj|contador_i[4]~40_combout\,
	cout => \bloque_reloj|contador_i[4]~41\);

-- Location: FF_X23_Y19_N9
\bloque_reloj|contador_i[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[4]~40_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(4));

-- Location: LCCOMB_X23_Y19_N10
\bloque_reloj|contador_i[5]~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[5]~42_combout\ = (\bloque_reloj|contador_i\(5) & (!\bloque_reloj|contador_i[4]~41\)) # (!\bloque_reloj|contador_i\(5) & ((\bloque_reloj|contador_i[4]~41\) # (GND)))
-- \bloque_reloj|contador_i[5]~43\ = CARRY((!\bloque_reloj|contador_i[4]~41\) # (!\bloque_reloj|contador_i\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(5),
	datad => VCC,
	cin => \bloque_reloj|contador_i[4]~41\,
	combout => \bloque_reloj|contador_i[5]~42_combout\,
	cout => \bloque_reloj|contador_i[5]~43\);

-- Location: FF_X23_Y19_N11
\bloque_reloj|contador_i[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[5]~42_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(5));

-- Location: LCCOMB_X23_Y19_N12
\bloque_reloj|contador_i[6]~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[6]~44_combout\ = (\bloque_reloj|contador_i\(6) & (\bloque_reloj|contador_i[5]~43\ $ (GND))) # (!\bloque_reloj|contador_i\(6) & (!\bloque_reloj|contador_i[5]~43\ & VCC))
-- \bloque_reloj|contador_i[6]~45\ = CARRY((\bloque_reloj|contador_i\(6) & !\bloque_reloj|contador_i[5]~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(6),
	datad => VCC,
	cin => \bloque_reloj|contador_i[5]~43\,
	combout => \bloque_reloj|contador_i[6]~44_combout\,
	cout => \bloque_reloj|contador_i[6]~45\);

-- Location: FF_X23_Y19_N13
\bloque_reloj|contador_i[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[6]~44_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(6));

-- Location: LCCOMB_X23_Y19_N14
\bloque_reloj|contador_i[7]~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[7]~46_combout\ = (\bloque_reloj|contador_i\(7) & (!\bloque_reloj|contador_i[6]~45\)) # (!\bloque_reloj|contador_i\(7) & ((\bloque_reloj|contador_i[6]~45\) # (GND)))
-- \bloque_reloj|contador_i[7]~47\ = CARRY((!\bloque_reloj|contador_i[6]~45\) # (!\bloque_reloj|contador_i\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(7),
	datad => VCC,
	cin => \bloque_reloj|contador_i[6]~45\,
	combout => \bloque_reloj|contador_i[7]~46_combout\,
	cout => \bloque_reloj|contador_i[7]~47\);

-- Location: FF_X23_Y19_N15
\bloque_reloj|contador_i[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[7]~46_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(7));

-- Location: LCCOMB_X23_Y19_N16
\bloque_reloj|contador_i[8]~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[8]~48_combout\ = (\bloque_reloj|contador_i\(8) & (\bloque_reloj|contador_i[7]~47\ $ (GND))) # (!\bloque_reloj|contador_i\(8) & (!\bloque_reloj|contador_i[7]~47\ & VCC))
-- \bloque_reloj|contador_i[8]~49\ = CARRY((\bloque_reloj|contador_i\(8) & !\bloque_reloj|contador_i[7]~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(8),
	datad => VCC,
	cin => \bloque_reloj|contador_i[7]~47\,
	combout => \bloque_reloj|contador_i[8]~48_combout\,
	cout => \bloque_reloj|contador_i[8]~49\);

-- Location: FF_X23_Y19_N17
\bloque_reloj|contador_i[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[8]~48_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(8));

-- Location: LCCOMB_X23_Y19_N18
\bloque_reloj|contador_i[9]~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[9]~50_combout\ = (\bloque_reloj|contador_i\(9) & (!\bloque_reloj|contador_i[8]~49\)) # (!\bloque_reloj|contador_i\(9) & ((\bloque_reloj|contador_i[8]~49\) # (GND)))
-- \bloque_reloj|contador_i[9]~51\ = CARRY((!\bloque_reloj|contador_i[8]~49\) # (!\bloque_reloj|contador_i\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(9),
	datad => VCC,
	cin => \bloque_reloj|contador_i[8]~49\,
	combout => \bloque_reloj|contador_i[9]~50_combout\,
	cout => \bloque_reloj|contador_i[9]~51\);

-- Location: FF_X23_Y19_N19
\bloque_reloj|contador_i[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[9]~50_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(9));

-- Location: LCCOMB_X23_Y19_N20
\bloque_reloj|contador_i[10]~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[10]~52_combout\ = (\bloque_reloj|contador_i\(10) & (\bloque_reloj|contador_i[9]~51\ $ (GND))) # (!\bloque_reloj|contador_i\(10) & (!\bloque_reloj|contador_i[9]~51\ & VCC))
-- \bloque_reloj|contador_i[10]~53\ = CARRY((\bloque_reloj|contador_i\(10) & !\bloque_reloj|contador_i[9]~51\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(10),
	datad => VCC,
	cin => \bloque_reloj|contador_i[9]~51\,
	combout => \bloque_reloj|contador_i[10]~52_combout\,
	cout => \bloque_reloj|contador_i[10]~53\);

-- Location: FF_X23_Y19_N21
\bloque_reloj|contador_i[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[10]~52_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(10));

-- Location: LCCOMB_X23_Y19_N22
\bloque_reloj|contador_i[11]~54\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[11]~54_combout\ = (\bloque_reloj|contador_i\(11) & (!\bloque_reloj|contador_i[10]~53\)) # (!\bloque_reloj|contador_i\(11) & ((\bloque_reloj|contador_i[10]~53\) # (GND)))
-- \bloque_reloj|contador_i[11]~55\ = CARRY((!\bloque_reloj|contador_i[10]~53\) # (!\bloque_reloj|contador_i\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(11),
	datad => VCC,
	cin => \bloque_reloj|contador_i[10]~53\,
	combout => \bloque_reloj|contador_i[11]~54_combout\,
	cout => \bloque_reloj|contador_i[11]~55\);

-- Location: FF_X23_Y19_N23
\bloque_reloj|contador_i[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[11]~54_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(11));

-- Location: LCCOMB_X23_Y19_N24
\bloque_reloj|contador_i[12]~56\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[12]~56_combout\ = (\bloque_reloj|contador_i\(12) & (\bloque_reloj|contador_i[11]~55\ $ (GND))) # (!\bloque_reloj|contador_i\(12) & (!\bloque_reloj|contador_i[11]~55\ & VCC))
-- \bloque_reloj|contador_i[12]~57\ = CARRY((\bloque_reloj|contador_i\(12) & !\bloque_reloj|contador_i[11]~55\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(12),
	datad => VCC,
	cin => \bloque_reloj|contador_i[11]~55\,
	combout => \bloque_reloj|contador_i[12]~56_combout\,
	cout => \bloque_reloj|contador_i[12]~57\);

-- Location: FF_X23_Y19_N25
\bloque_reloj|contador_i[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[12]~56_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(12));

-- Location: LCCOMB_X23_Y19_N26
\bloque_reloj|contador_i[13]~58\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[13]~58_combout\ = (\bloque_reloj|contador_i\(13) & (!\bloque_reloj|contador_i[12]~57\)) # (!\bloque_reloj|contador_i\(13) & ((\bloque_reloj|contador_i[12]~57\) # (GND)))
-- \bloque_reloj|contador_i[13]~59\ = CARRY((!\bloque_reloj|contador_i[12]~57\) # (!\bloque_reloj|contador_i\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(13),
	datad => VCC,
	cin => \bloque_reloj|contador_i[12]~57\,
	combout => \bloque_reloj|contador_i[13]~58_combout\,
	cout => \bloque_reloj|contador_i[13]~59\);

-- Location: FF_X23_Y19_N27
\bloque_reloj|contador_i[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[13]~58_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(13));

-- Location: LCCOMB_X23_Y19_N28
\bloque_reloj|contador_i[14]~60\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[14]~60_combout\ = (\bloque_reloj|contador_i\(14) & (\bloque_reloj|contador_i[13]~59\ $ (GND))) # (!\bloque_reloj|contador_i\(14) & (!\bloque_reloj|contador_i[13]~59\ & VCC))
-- \bloque_reloj|contador_i[14]~61\ = CARRY((\bloque_reloj|contador_i\(14) & !\bloque_reloj|contador_i[13]~59\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(14),
	datad => VCC,
	cin => \bloque_reloj|contador_i[13]~59\,
	combout => \bloque_reloj|contador_i[14]~60_combout\,
	cout => \bloque_reloj|contador_i[14]~61\);

-- Location: FF_X23_Y19_N29
\bloque_reloj|contador_i[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[14]~60_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(14));

-- Location: LCCOMB_X23_Y19_N30
\bloque_reloj|contador_i[15]~62\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[15]~62_combout\ = (\bloque_reloj|contador_i\(15) & (!\bloque_reloj|contador_i[14]~61\)) # (!\bloque_reloj|contador_i\(15) & ((\bloque_reloj|contador_i[14]~61\) # (GND)))
-- \bloque_reloj|contador_i[15]~63\ = CARRY((!\bloque_reloj|contador_i[14]~61\) # (!\bloque_reloj|contador_i\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(15),
	datad => VCC,
	cin => \bloque_reloj|contador_i[14]~61\,
	combout => \bloque_reloj|contador_i[15]~62_combout\,
	cout => \bloque_reloj|contador_i[15]~63\);

-- Location: FF_X23_Y19_N31
\bloque_reloj|contador_i[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[15]~62_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(15));

-- Location: LCCOMB_X23_Y18_N0
\bloque_reloj|contador_i[16]~64\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[16]~64_combout\ = (\bloque_reloj|contador_i\(16) & (\bloque_reloj|contador_i[15]~63\ $ (GND))) # (!\bloque_reloj|contador_i\(16) & (!\bloque_reloj|contador_i[15]~63\ & VCC))
-- \bloque_reloj|contador_i[16]~65\ = CARRY((\bloque_reloj|contador_i\(16) & !\bloque_reloj|contador_i[15]~63\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(16),
	datad => VCC,
	cin => \bloque_reloj|contador_i[15]~63\,
	combout => \bloque_reloj|contador_i[16]~64_combout\,
	cout => \bloque_reloj|contador_i[16]~65\);

-- Location: FF_X23_Y18_N1
\bloque_reloj|contador_i[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[16]~64_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(16));

-- Location: LCCOMB_X23_Y18_N2
\bloque_reloj|contador_i[17]~66\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[17]~66_combout\ = (\bloque_reloj|contador_i\(17) & (!\bloque_reloj|contador_i[16]~65\)) # (!\bloque_reloj|contador_i\(17) & ((\bloque_reloj|contador_i[16]~65\) # (GND)))
-- \bloque_reloj|contador_i[17]~67\ = CARRY((!\bloque_reloj|contador_i[16]~65\) # (!\bloque_reloj|contador_i\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(17),
	datad => VCC,
	cin => \bloque_reloj|contador_i[16]~65\,
	combout => \bloque_reloj|contador_i[17]~66_combout\,
	cout => \bloque_reloj|contador_i[17]~67\);

-- Location: FF_X23_Y18_N3
\bloque_reloj|contador_i[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[17]~66_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(17));

-- Location: LCCOMB_X23_Y18_N4
\bloque_reloj|contador_i[18]~68\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[18]~68_combout\ = (\bloque_reloj|contador_i\(18) & (\bloque_reloj|contador_i[17]~67\ $ (GND))) # (!\bloque_reloj|contador_i\(18) & (!\bloque_reloj|contador_i[17]~67\ & VCC))
-- \bloque_reloj|contador_i[18]~69\ = CARRY((\bloque_reloj|contador_i\(18) & !\bloque_reloj|contador_i[17]~67\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(18),
	datad => VCC,
	cin => \bloque_reloj|contador_i[17]~67\,
	combout => \bloque_reloj|contador_i[18]~68_combout\,
	cout => \bloque_reloj|contador_i[18]~69\);

-- Location: FF_X23_Y18_N5
\bloque_reloj|contador_i[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[18]~68_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(18));

-- Location: LCCOMB_X23_Y18_N6
\bloque_reloj|contador_i[19]~70\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[19]~70_combout\ = (\bloque_reloj|contador_i\(19) & (!\bloque_reloj|contador_i[18]~69\)) # (!\bloque_reloj|contador_i\(19) & ((\bloque_reloj|contador_i[18]~69\) # (GND)))
-- \bloque_reloj|contador_i[19]~71\ = CARRY((!\bloque_reloj|contador_i[18]~69\) # (!\bloque_reloj|contador_i\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(19),
	datad => VCC,
	cin => \bloque_reloj|contador_i[18]~69\,
	combout => \bloque_reloj|contador_i[19]~70_combout\,
	cout => \bloque_reloj|contador_i[19]~71\);

-- Location: FF_X23_Y18_N7
\bloque_reloj|contador_i[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[19]~70_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(19));

-- Location: LCCOMB_X23_Y18_N8
\bloque_reloj|contador_i[20]~72\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[20]~72_combout\ = (\bloque_reloj|contador_i\(20) & (\bloque_reloj|contador_i[19]~71\ $ (GND))) # (!\bloque_reloj|contador_i\(20) & (!\bloque_reloj|contador_i[19]~71\ & VCC))
-- \bloque_reloj|contador_i[20]~73\ = CARRY((\bloque_reloj|contador_i\(20) & !\bloque_reloj|contador_i[19]~71\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(20),
	datad => VCC,
	cin => \bloque_reloj|contador_i[19]~71\,
	combout => \bloque_reloj|contador_i[20]~72_combout\,
	cout => \bloque_reloj|contador_i[20]~73\);

-- Location: FF_X23_Y18_N9
\bloque_reloj|contador_i[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[20]~72_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(20));

-- Location: LCCOMB_X23_Y18_N10
\bloque_reloj|contador_i[21]~74\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[21]~74_combout\ = (\bloque_reloj|contador_i\(21) & (!\bloque_reloj|contador_i[20]~73\)) # (!\bloque_reloj|contador_i\(21) & ((\bloque_reloj|contador_i[20]~73\) # (GND)))
-- \bloque_reloj|contador_i[21]~75\ = CARRY((!\bloque_reloj|contador_i[20]~73\) # (!\bloque_reloj|contador_i\(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(21),
	datad => VCC,
	cin => \bloque_reloj|contador_i[20]~73\,
	combout => \bloque_reloj|contador_i[21]~74_combout\,
	cout => \bloque_reloj|contador_i[21]~75\);

-- Location: FF_X23_Y18_N11
\bloque_reloj|contador_i[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[21]~74_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(21));

-- Location: LCCOMB_X23_Y18_N12
\bloque_reloj|contador_i[22]~76\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[22]~76_combout\ = (\bloque_reloj|contador_i\(22) & (\bloque_reloj|contador_i[21]~75\ $ (GND))) # (!\bloque_reloj|contador_i\(22) & (!\bloque_reloj|contador_i[21]~75\ & VCC))
-- \bloque_reloj|contador_i[22]~77\ = CARRY((\bloque_reloj|contador_i\(22) & !\bloque_reloj|contador_i[21]~75\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(22),
	datad => VCC,
	cin => \bloque_reloj|contador_i[21]~75\,
	combout => \bloque_reloj|contador_i[22]~76_combout\,
	cout => \bloque_reloj|contador_i[22]~77\);

-- Location: FF_X23_Y18_N13
\bloque_reloj|contador_i[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[22]~76_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(22));

-- Location: LCCOMB_X23_Y18_N14
\bloque_reloj|contador_i[23]~78\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|contador_i[23]~78_combout\ = (\bloque_reloj|contador_i\(23) & (!\bloque_reloj|contador_i[22]~77\)) # (!\bloque_reloj|contador_i\(23) & ((\bloque_reloj|contador_i[22]~77\) # (GND)))
-- \bloque_reloj|contador_i[23]~79\ = CARRY((!\bloque_reloj|contador_i[22]~77\) # (!\bloque_reloj|contador_i\(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|contador_i\(23),
	datad => VCC,
	cin => \bloque_reloj|contador_i[22]~77\,
	combout => \bloque_reloj|contador_i[23]~78_combout\,
	cout => \bloque_reloj|contador_i[23]~79\);

-- Location: FF_X23_Y18_N15
\bloque_reloj|contador_i[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[23]~78_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(23));

-- Location: FF_X23_Y18_N17
\bloque_reloj|contador_i[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|contador_i[24]~80_combout\,
	sclr => \bloque_reloj|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|contador_i\(24));

-- Location: LCCOMB_X24_Y18_N30
\bloque_reloj|LessThan0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|LessThan0~1_combout\ = (!\bloque_reloj|contador_i\(24) & (!\bloque_reloj|contador_i\(30) & (!\bloque_reloj|contador_i\(29) & \bloque_reloj|LessThan0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|contador_i\(24),
	datab => \bloque_reloj|contador_i\(30),
	datac => \bloque_reloj|contador_i\(29),
	datad => \bloque_reloj|LessThan0~0_combout\,
	combout => \bloque_reloj|LessThan0~1_combout\);

-- Location: LCCOMB_X24_Y18_N16
\bloque_reloj|clk_aux~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|clk_aux~0_combout\ = \bloque_reloj|clk_aux~q\ $ (((!\bloque_reloj|LessThan0~1_combout\ & (!\bloque_reloj|contador_i\(31) & !\bloque_reloj|LessThan0~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_reloj|LessThan0~1_combout\,
	datab => \bloque_reloj|contador_i\(31),
	datac => \bloque_reloj|clk_aux~q\,
	datad => \bloque_reloj|LessThan0~9_combout\,
	combout => \bloque_reloj|clk_aux~0_combout\);

-- Location: LCCOMB_X24_Y18_N26
\bloque_reloj|clk_aux~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_reloj|clk_aux~feeder_combout\ = \bloque_reloj|clk_aux~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_reloj|clk_aux~0_combout\,
	combout => \bloque_reloj|clk_aux~feeder_combout\);

-- Location: FF_X24_Y18_N27
\bloque_reloj|clk_aux\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \bloque_reloj|clk_aux~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_reloj|clk_aux~q\);

-- Location: IOIBUF_X0_Y23_N1
\boton~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_boton,
	o => \boton~input_o\);

-- Location: LCCOMB_X32_Y28_N24
\btn_reg0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \btn_reg0~0_combout\ = !\boton~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \boton~input_o\,
	combout => \btn_reg0~0_combout\);

-- Location: FF_X32_Y28_N25
btn_reg0 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \btn_reg0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \btn_reg0~q\);

-- Location: FF_X36_Y28_N15
btn_reg1 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	asdata => \btn_reg0~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \btn_reg1~q\);

-- Location: LCCOMB_X33_Y28_N10
\btn_old~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \btn_old~feeder_combout\ = \btn_reg1~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \btn_reg1~q\,
	combout => \btn_old~feeder_combout\);

-- Location: FF_X33_Y28_N11
btn_old : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \btn_old~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \btn_old~q\);

-- Location: LCCOMB_X37_Y28_N6
\tiempo_press[0]~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[0]~27_combout\ = tiempo_press(0) $ (VCC)
-- \tiempo_press[0]~28\ = CARRY(tiempo_press(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_press(0),
	datad => VCC,
	combout => \tiempo_press[0]~27_combout\,
	cout => \tiempo_press[0]~28\);

-- Location: LCCOMB_X36_Y28_N4
\tiempo_press[2]~79\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[2]~79_combout\ = (!\LessThan1~7_combout\) # (!\btn_reg1~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \btn_reg1~q\,
	datad => \LessThan1~7_combout\,
	combout => \tiempo_press[2]~79_combout\);

-- Location: FF_X37_Y28_N7
\tiempo_press[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[0]~27_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(0));

-- Location: LCCOMB_X37_Y28_N8
\tiempo_press[1]~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[1]~29_combout\ = (tiempo_press(1) & (!\tiempo_press[0]~28\)) # (!tiempo_press(1) & ((\tiempo_press[0]~28\) # (GND)))
-- \tiempo_press[1]~30\ = CARRY((!\tiempo_press[0]~28\) # (!tiempo_press(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_press(1),
	datad => VCC,
	cin => \tiempo_press[0]~28\,
	combout => \tiempo_press[1]~29_combout\,
	cout => \tiempo_press[1]~30\);

-- Location: FF_X37_Y28_N9
\tiempo_press[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[1]~29_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(1));

-- Location: LCCOMB_X37_Y28_N10
\tiempo_press[2]~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[2]~31_combout\ = (tiempo_press(2) & (\tiempo_press[1]~30\ $ (GND))) # (!tiempo_press(2) & (!\tiempo_press[1]~30\ & VCC))
-- \tiempo_press[2]~32\ = CARRY((tiempo_press(2) & !\tiempo_press[1]~30\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_press(2),
	datad => VCC,
	cin => \tiempo_press[1]~30\,
	combout => \tiempo_press[2]~31_combout\,
	cout => \tiempo_press[2]~32\);

-- Location: FF_X37_Y28_N11
\tiempo_press[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[2]~31_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(2));

-- Location: LCCOMB_X37_Y28_N12
\tiempo_press[3]~33\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[3]~33_combout\ = (tiempo_press(3) & (!\tiempo_press[2]~32\)) # (!tiempo_press(3) & ((\tiempo_press[2]~32\) # (GND)))
-- \tiempo_press[3]~34\ = CARRY((!\tiempo_press[2]~32\) # (!tiempo_press(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_press(3),
	datad => VCC,
	cin => \tiempo_press[2]~32\,
	combout => \tiempo_press[3]~33_combout\,
	cout => \tiempo_press[3]~34\);

-- Location: FF_X37_Y28_N13
\tiempo_press[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[3]~33_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(3));

-- Location: LCCOMB_X37_Y28_N14
\tiempo_press[4]~35\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[4]~35_combout\ = (tiempo_press(4) & (\tiempo_press[3]~34\ $ (GND))) # (!tiempo_press(4) & (!\tiempo_press[3]~34\ & VCC))
-- \tiempo_press[4]~36\ = CARRY((tiempo_press(4) & !\tiempo_press[3]~34\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_press(4),
	datad => VCC,
	cin => \tiempo_press[3]~34\,
	combout => \tiempo_press[4]~35_combout\,
	cout => \tiempo_press[4]~36\);

-- Location: FF_X37_Y28_N15
\tiempo_press[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[4]~35_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(4));

-- Location: LCCOMB_X37_Y28_N16
\tiempo_press[5]~37\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[5]~37_combout\ = (tiempo_press(5) & (!\tiempo_press[4]~36\)) # (!tiempo_press(5) & ((\tiempo_press[4]~36\) # (GND)))
-- \tiempo_press[5]~38\ = CARRY((!\tiempo_press[4]~36\) # (!tiempo_press(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_press(5),
	datad => VCC,
	cin => \tiempo_press[4]~36\,
	combout => \tiempo_press[5]~37_combout\,
	cout => \tiempo_press[5]~38\);

-- Location: FF_X37_Y28_N17
\tiempo_press[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[5]~37_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(5));

-- Location: LCCOMB_X37_Y28_N18
\tiempo_press[6]~39\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[6]~39_combout\ = (tiempo_press(6) & (\tiempo_press[5]~38\ $ (GND))) # (!tiempo_press(6) & (!\tiempo_press[5]~38\ & VCC))
-- \tiempo_press[6]~40\ = CARRY((tiempo_press(6) & !\tiempo_press[5]~38\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_press(6),
	datad => VCC,
	cin => \tiempo_press[5]~38\,
	combout => \tiempo_press[6]~39_combout\,
	cout => \tiempo_press[6]~40\);

-- Location: FF_X37_Y28_N19
\tiempo_press[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[6]~39_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(6));

-- Location: LCCOMB_X37_Y28_N20
\tiempo_press[7]~41\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[7]~41_combout\ = (tiempo_press(7) & (!\tiempo_press[6]~40\)) # (!tiempo_press(7) & ((\tiempo_press[6]~40\) # (GND)))
-- \tiempo_press[7]~42\ = CARRY((!\tiempo_press[6]~40\) # (!tiempo_press(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_press(7),
	datad => VCC,
	cin => \tiempo_press[6]~40\,
	combout => \tiempo_press[7]~41_combout\,
	cout => \tiempo_press[7]~42\);

-- Location: FF_X37_Y28_N21
\tiempo_press[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[7]~41_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(7));

-- Location: LCCOMB_X37_Y28_N22
\tiempo_press[8]~43\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[8]~43_combout\ = (tiempo_press(8) & (\tiempo_press[7]~42\ $ (GND))) # (!tiempo_press(8) & (!\tiempo_press[7]~42\ & VCC))
-- \tiempo_press[8]~44\ = CARRY((tiempo_press(8) & !\tiempo_press[7]~42\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_press(8),
	datad => VCC,
	cin => \tiempo_press[7]~42\,
	combout => \tiempo_press[8]~43_combout\,
	cout => \tiempo_press[8]~44\);

-- Location: FF_X37_Y28_N23
\tiempo_press[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[8]~43_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(8));

-- Location: LCCOMB_X37_Y28_N24
\tiempo_press[9]~45\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[9]~45_combout\ = (tiempo_press(9) & (!\tiempo_press[8]~44\)) # (!tiempo_press(9) & ((\tiempo_press[8]~44\) # (GND)))
-- \tiempo_press[9]~46\ = CARRY((!\tiempo_press[8]~44\) # (!tiempo_press(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_press(9),
	datad => VCC,
	cin => \tiempo_press[8]~44\,
	combout => \tiempo_press[9]~45_combout\,
	cout => \tiempo_press[9]~46\);

-- Location: FF_X37_Y28_N25
\tiempo_press[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[9]~45_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(9));

-- Location: LCCOMB_X37_Y28_N26
\tiempo_press[10]~47\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[10]~47_combout\ = (tiempo_press(10) & (\tiempo_press[9]~46\ $ (GND))) # (!tiempo_press(10) & (!\tiempo_press[9]~46\ & VCC))
-- \tiempo_press[10]~48\ = CARRY((tiempo_press(10) & !\tiempo_press[9]~46\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_press(10),
	datad => VCC,
	cin => \tiempo_press[9]~46\,
	combout => \tiempo_press[10]~47_combout\,
	cout => \tiempo_press[10]~48\);

-- Location: FF_X37_Y28_N27
\tiempo_press[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[10]~47_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(10));

-- Location: LCCOMB_X37_Y28_N28
\tiempo_press[11]~49\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[11]~49_combout\ = (tiempo_press(11) & (!\tiempo_press[10]~48\)) # (!tiempo_press(11) & ((\tiempo_press[10]~48\) # (GND)))
-- \tiempo_press[11]~50\ = CARRY((!\tiempo_press[10]~48\) # (!tiempo_press(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_press(11),
	datad => VCC,
	cin => \tiempo_press[10]~48\,
	combout => \tiempo_press[11]~49_combout\,
	cout => \tiempo_press[11]~50\);

-- Location: FF_X37_Y28_N29
\tiempo_press[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[11]~49_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(11));

-- Location: LCCOMB_X37_Y28_N30
\tiempo_press[12]~51\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[12]~51_combout\ = (tiempo_press(12) & (\tiempo_press[11]~50\ $ (GND))) # (!tiempo_press(12) & (!\tiempo_press[11]~50\ & VCC))
-- \tiempo_press[12]~52\ = CARRY((tiempo_press(12) & !\tiempo_press[11]~50\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_press(12),
	datad => VCC,
	cin => \tiempo_press[11]~50\,
	combout => \tiempo_press[12]~51_combout\,
	cout => \tiempo_press[12]~52\);

-- Location: FF_X37_Y28_N31
\tiempo_press[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[12]~51_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(12));

-- Location: LCCOMB_X37_Y27_N0
\tiempo_press[13]~53\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[13]~53_combout\ = (tiempo_press(13) & (!\tiempo_press[12]~52\)) # (!tiempo_press(13) & ((\tiempo_press[12]~52\) # (GND)))
-- \tiempo_press[13]~54\ = CARRY((!\tiempo_press[12]~52\) # (!tiempo_press(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_press(13),
	datad => VCC,
	cin => \tiempo_press[12]~52\,
	combout => \tiempo_press[13]~53_combout\,
	cout => \tiempo_press[13]~54\);

-- Location: FF_X37_Y27_N1
\tiempo_press[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[13]~53_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(13));

-- Location: LCCOMB_X37_Y27_N2
\tiempo_press[14]~55\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[14]~55_combout\ = (tiempo_press(14) & (\tiempo_press[13]~54\ $ (GND))) # (!tiempo_press(14) & (!\tiempo_press[13]~54\ & VCC))
-- \tiempo_press[14]~56\ = CARRY((tiempo_press(14) & !\tiempo_press[13]~54\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_press(14),
	datad => VCC,
	cin => \tiempo_press[13]~54\,
	combout => \tiempo_press[14]~55_combout\,
	cout => \tiempo_press[14]~56\);

-- Location: FF_X37_Y27_N3
\tiempo_press[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[14]~55_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(14));

-- Location: LCCOMB_X37_Y27_N4
\tiempo_press[15]~57\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[15]~57_combout\ = (tiempo_press(15) & (!\tiempo_press[14]~56\)) # (!tiempo_press(15) & ((\tiempo_press[14]~56\) # (GND)))
-- \tiempo_press[15]~58\ = CARRY((!\tiempo_press[14]~56\) # (!tiempo_press(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_press(15),
	datad => VCC,
	cin => \tiempo_press[14]~56\,
	combout => \tiempo_press[15]~57_combout\,
	cout => \tiempo_press[15]~58\);

-- Location: LCCOMB_X37_Y28_N2
\tiempo_press[15]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[15]~feeder_combout\ = \tiempo_press[15]~57_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \tiempo_press[15]~57_combout\,
	combout => \tiempo_press[15]~feeder_combout\);

-- Location: FF_X37_Y28_N3
\tiempo_press[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[15]~feeder_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(15));

-- Location: LCCOMB_X37_Y27_N6
\tiempo_press[16]~59\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[16]~59_combout\ = (tiempo_press(16) & (\tiempo_press[15]~58\ $ (GND))) # (!tiempo_press(16) & (!\tiempo_press[15]~58\ & VCC))
-- \tiempo_press[16]~60\ = CARRY((tiempo_press(16) & !\tiempo_press[15]~58\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_press(16),
	datad => VCC,
	cin => \tiempo_press[15]~58\,
	combout => \tiempo_press[16]~59_combout\,
	cout => \tiempo_press[16]~60\);

-- Location: FF_X37_Y27_N7
\tiempo_press[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[16]~59_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(16));

-- Location: LCCOMB_X37_Y27_N8
\tiempo_press[17]~61\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[17]~61_combout\ = (tiempo_press(17) & (!\tiempo_press[16]~60\)) # (!tiempo_press(17) & ((\tiempo_press[16]~60\) # (GND)))
-- \tiempo_press[17]~62\ = CARRY((!\tiempo_press[16]~60\) # (!tiempo_press(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_press(17),
	datad => VCC,
	cin => \tiempo_press[16]~60\,
	combout => \tiempo_press[17]~61_combout\,
	cout => \tiempo_press[17]~62\);

-- Location: FF_X37_Y27_N9
\tiempo_press[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[17]~61_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(17));

-- Location: LCCOMB_X37_Y27_N10
\tiempo_press[18]~63\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[18]~63_combout\ = (tiempo_press(18) & (\tiempo_press[17]~62\ $ (GND))) # (!tiempo_press(18) & (!\tiempo_press[17]~62\ & VCC))
-- \tiempo_press[18]~64\ = CARRY((tiempo_press(18) & !\tiempo_press[17]~62\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_press(18),
	datad => VCC,
	cin => \tiempo_press[17]~62\,
	combout => \tiempo_press[18]~63_combout\,
	cout => \tiempo_press[18]~64\);

-- Location: FF_X37_Y27_N11
\tiempo_press[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[18]~63_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(18));

-- Location: LCCOMB_X37_Y27_N12
\tiempo_press[19]~65\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[19]~65_combout\ = (tiempo_press(19) & (!\tiempo_press[18]~64\)) # (!tiempo_press(19) & ((\tiempo_press[18]~64\) # (GND)))
-- \tiempo_press[19]~66\ = CARRY((!\tiempo_press[18]~64\) # (!tiempo_press(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_press(19),
	datad => VCC,
	cin => \tiempo_press[18]~64\,
	combout => \tiempo_press[19]~65_combout\,
	cout => \tiempo_press[19]~66\);

-- Location: FF_X37_Y27_N13
\tiempo_press[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[19]~65_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(19));

-- Location: LCCOMB_X37_Y27_N14
\tiempo_press[20]~67\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[20]~67_combout\ = (tiempo_press(20) & (\tiempo_press[19]~66\ $ (GND))) # (!tiempo_press(20) & (!\tiempo_press[19]~66\ & VCC))
-- \tiempo_press[20]~68\ = CARRY((tiempo_press(20) & !\tiempo_press[19]~66\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_press(20),
	datad => VCC,
	cin => \tiempo_press[19]~66\,
	combout => \tiempo_press[20]~67_combout\,
	cout => \tiempo_press[20]~68\);

-- Location: FF_X37_Y27_N15
\tiempo_press[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[20]~67_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(20));

-- Location: LCCOMB_X37_Y27_N16
\tiempo_press[21]~69\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[21]~69_combout\ = (tiempo_press(21) & (!\tiempo_press[20]~68\)) # (!tiempo_press(21) & ((\tiempo_press[20]~68\) # (GND)))
-- \tiempo_press[21]~70\ = CARRY((!\tiempo_press[20]~68\) # (!tiempo_press(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_press(21),
	datad => VCC,
	cin => \tiempo_press[20]~68\,
	combout => \tiempo_press[21]~69_combout\,
	cout => \tiempo_press[21]~70\);

-- Location: FF_X37_Y27_N17
\tiempo_press[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[21]~69_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(21));

-- Location: LCCOMB_X37_Y27_N18
\tiempo_press[22]~71\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[22]~71_combout\ = (tiempo_press(22) & (\tiempo_press[21]~70\ $ (GND))) # (!tiempo_press(22) & (!\tiempo_press[21]~70\ & VCC))
-- \tiempo_press[22]~72\ = CARRY((tiempo_press(22) & !\tiempo_press[21]~70\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_press(22),
	datad => VCC,
	cin => \tiempo_press[21]~70\,
	combout => \tiempo_press[22]~71_combout\,
	cout => \tiempo_press[22]~72\);

-- Location: FF_X37_Y27_N19
\tiempo_press[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[22]~71_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(22));

-- Location: LCCOMB_X37_Y27_N20
\tiempo_press[23]~73\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[23]~73_combout\ = (tiempo_press(23) & (!\tiempo_press[22]~72\)) # (!tiempo_press(23) & ((\tiempo_press[22]~72\) # (GND)))
-- \tiempo_press[23]~74\ = CARRY((!\tiempo_press[22]~72\) # (!tiempo_press(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_press(23),
	datad => VCC,
	cin => \tiempo_press[22]~72\,
	combout => \tiempo_press[23]~73_combout\,
	cout => \tiempo_press[23]~74\);

-- Location: FF_X37_Y27_N21
\tiempo_press[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[23]~73_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(23));

-- Location: LCCOMB_X37_Y27_N22
\tiempo_press[24]~75\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[24]~75_combout\ = (tiempo_press(24) & (\tiempo_press[23]~74\ $ (GND))) # (!tiempo_press(24) & (!\tiempo_press[23]~74\ & VCC))
-- \tiempo_press[24]~76\ = CARRY((tiempo_press(24) & !\tiempo_press[23]~74\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_press(24),
	datad => VCC,
	cin => \tiempo_press[23]~74\,
	combout => \tiempo_press[24]~75_combout\,
	cout => \tiempo_press[24]~76\);

-- Location: FF_X37_Y27_N23
\tiempo_press[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[24]~75_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(24));

-- Location: LCCOMB_X37_Y27_N24
\tiempo_press[25]~77\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[25]~77_combout\ = (tiempo_press(25) & (!\tiempo_press[24]~76\)) # (!tiempo_press(25) & ((\tiempo_press[24]~76\) # (GND)))
-- \tiempo_press[25]~78\ = CARRY((!\tiempo_press[24]~76\) # (!tiempo_press(25)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tiempo_press(25),
	datad => VCC,
	cin => \tiempo_press[24]~76\,
	combout => \tiempo_press[25]~77_combout\,
	cout => \tiempo_press[25]~78\);

-- Location: FF_X37_Y27_N25
\tiempo_press[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[25]~77_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(25));

-- Location: LCCOMB_X37_Y27_N26
\tiempo_press[26]~80\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tiempo_press[26]~80_combout\ = tiempo_press(26) $ (!\tiempo_press[25]~78\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_press(26),
	cin => \tiempo_press[25]~78\,
	combout => \tiempo_press[26]~80_combout\);

-- Location: FF_X37_Y27_N27
\tiempo_press[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \tiempo_press[26]~80_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	ena => \tiempo_press[2]~79_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tiempo_press(26));

-- Location: LCCOMB_X37_Y27_N30
\LessThan1~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan1~3_combout\ = (tiempo_press(26) & (tiempo_press(22) & (tiempo_press(24) & tiempo_press(23))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_press(26),
	datab => tiempo_press(22),
	datac => tiempo_press(24),
	datad => tiempo_press(23),
	combout => \LessThan1~3_combout\);

-- Location: LCCOMB_X37_Y27_N28
\LessThan1~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan1~2_combout\ = (tiempo_press(21) & (tiempo_press(20) & ((tiempo_press(18)) # (tiempo_press(19)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_press(18),
	datab => tiempo_press(21),
	datac => tiempo_press(20),
	datad => tiempo_press(19),
	combout => \LessThan1~2_combout\);

-- Location: LCCOMB_X36_Y28_N16
\LessThan1~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan1~4_combout\ = (!tiempo_press(8) & (!tiempo_press(19) & (!tiempo_press(17) & !tiempo_press(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_press(8),
	datab => tiempo_press(19),
	datac => tiempo_press(17),
	datad => tiempo_press(9),
	combout => \LessThan1~4_combout\);

-- Location: LCCOMB_X36_Y28_N22
\LessThan1~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan1~5_combout\ = (!tiempo_press(12) & (!tiempo_press(11) & (!tiempo_press(10) & \LessThan1~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_press(12),
	datab => tiempo_press(11),
	datac => tiempo_press(10),
	datad => \LessThan1~4_combout\,
	combout => \LessThan1~5_combout\);

-- Location: LCCOMB_X36_Y28_N0
\LessThan1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan1~0_combout\ = (tiempo_press(13) & (tiempo_press(16) & tiempo_press(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => tiempo_press(13),
	datac => tiempo_press(16),
	datad => tiempo_press(15),
	combout => \LessThan1~0_combout\);

-- Location: LCCOMB_X36_Y28_N2
\LessThan1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan1~1_combout\ = (tiempo_press(19)) # ((tiempo_press(17)) # ((tiempo_press(14) & \LessThan1~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_press(19),
	datab => tiempo_press(17),
	datac => tiempo_press(14),
	datad => \LessThan1~0_combout\,
	combout => \LessThan1~1_combout\);

-- Location: LCCOMB_X36_Y28_N18
\LessThan1~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan1~6_combout\ = ((\LessThan1~2_combout\ & (!\LessThan1~5_combout\ & \LessThan1~1_combout\))) # (!\LessThan1~3_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan1~3_combout\,
	datab => \LessThan1~2_combout\,
	datac => \LessThan1~5_combout\,
	datad => \LessThan1~1_combout\,
	combout => \LessThan1~6_combout\);

-- Location: LCCOMB_X36_Y28_N20
\LessThan1~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LessThan1~7_combout\ = (\LessThan1~3_combout\ & ((\LessThan1~6_combout\) # ((tiempo_press(26) & tiempo_press(25))))) # (!\LessThan1~3_combout\ & (tiempo_press(26) & (tiempo_press(25) & \LessThan1~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tiempo_press(26),
	datab => tiempo_press(25),
	datac => \LessThan1~3_combout\,
	datad => \LessThan1~6_combout\,
	combout => \LessThan1~7_combout\);

-- Location: LCCOMB_X37_Y28_N4
\reset_largo~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reset_largo~0_combout\ = (\reset_largo~q\) # (\LessThan1~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reset_largo~q\,
	datad => \LessThan1~7_combout\,
	combout => \reset_largo~0_combout\);

-- Location: FF_X37_Y28_N5
reset_largo : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \reset_largo~0_combout\,
	sclr => \ALT_INV_btn_reg1~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reset_largo~q\);

-- Location: LCCOMB_X33_Y28_N30
\contando~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \contando~0_combout\ = \contando~q\ $ (((\btn_old~q\ & !\reset_largo~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \btn_old~q\,
	datab => \reset_largo~q\,
	datac => \contando~q\,
	combout => \contando~0_combout\);

-- Location: LCCOMB_X36_Y28_N14
\contando~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \contando~1_combout\ = ((!\reset_largo~q\ & \LessThan1~7_combout\)) # (!\btn_reg1~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset_largo~q\,
	datac => \btn_reg1~q\,
	datad => \LessThan1~7_combout\,
	combout => \contando~1_combout\);

-- Location: FF_X33_Y28_N31
contando : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~input_o\,
	d => \contando~0_combout\,
	sclr => \btn_reg1~q\,
	ena => \contando~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \contando~q\);

-- Location: LCCOMB_X24_Y18_N14
\comb~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \comb~0_combout\ = LCELL((\bloque_reloj|clk_aux~q\ & \contando~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_reloj|clk_aux~q\,
	datad => \contando~q\,
	combout => \comb~0_combout\);

-- Location: CLKCTRL_G11
\comb~0clkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \comb~0clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \comb~0clkctrl_outclk\);

-- Location: LCCOMB_X35_Y28_N4
\bloque_conteo|u_reg[0]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_conteo|u_reg[0]~3_combout\ = !\bloque_conteo|u_reg\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_conteo|u_reg\(0),
	combout => \bloque_conteo|u_reg[0]~3_combout\);

-- Location: LCCOMB_X36_Y28_N12
\reset_n_cnt~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \reset_n_cnt~0_combout\ = (!\reset_largo~q\ & (\btn_reg1~q\ & \LessThan1~7_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset_largo~q\,
	datac => \btn_reg1~q\,
	datad => \LessThan1~7_combout\,
	combout => \reset_n_cnt~0_combout\);

-- Location: FF_X36_Y28_N13
reset_n_cnt : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_pr~inputclkctrl_outclk\,
	d => \reset_n_cnt~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reset_n_cnt~q\);

-- Location: FF_X35_Y28_N5
\bloque_conteo|u_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_conteo|u_reg[0]~3_combout\,
	clrn => \ALT_INV_reset_n_cnt~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_conteo|u_reg\(0));

-- Location: LCCOMB_X35_Y28_N14
\bloque_conteo|u_reg~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_conteo|u_reg~2_combout\ = (\bloque_conteo|u_reg\(2) & (\bloque_conteo|u_reg\(3) $ (((\bloque_conteo|u_reg\(0) & \bloque_conteo|u_reg\(1)))))) # (!\bloque_conteo|u_reg\(2) & (\bloque_conteo|u_reg\(3) & ((\bloque_conteo|u_reg\(1)) # 
-- (!\bloque_conteo|u_reg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|u_reg\(2),
	datab => \bloque_conteo|u_reg\(0),
	datac => \bloque_conteo|u_reg\(3),
	datad => \bloque_conteo|u_reg\(1),
	combout => \bloque_conteo|u_reg~2_combout\);

-- Location: FF_X35_Y28_N15
\bloque_conteo|u_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_conteo|u_reg~2_combout\,
	clrn => \ALT_INV_reset_n_cnt~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_conteo|u_reg\(3));

-- Location: LCCOMB_X35_Y28_N22
\bloque_conteo|u_reg~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_conteo|u_reg~0_combout\ = (\bloque_conteo|u_reg\(1) & (((!\bloque_conteo|u_reg\(0))))) # (!\bloque_conteo|u_reg\(1) & (\bloque_conteo|u_reg\(0) & ((\bloque_conteo|u_reg\(2)) # (!\bloque_conteo|u_reg\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|u_reg\(2),
	datab => \bloque_conteo|u_reg\(3),
	datac => \bloque_conteo|u_reg\(1),
	datad => \bloque_conteo|u_reg\(0),
	combout => \bloque_conteo|u_reg~0_combout\);

-- Location: FF_X35_Y28_N23
\bloque_conteo|u_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_conteo|u_reg~0_combout\,
	clrn => \ALT_INV_reset_n_cnt~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_conteo|u_reg\(1));

-- Location: LCCOMB_X35_Y28_N12
\bloque_conteo|u_reg[2]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_conteo|u_reg[2]~1_combout\ = \bloque_conteo|u_reg\(2) $ (((\bloque_conteo|u_reg\(0) & \bloque_conteo|u_reg\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|u_reg\(0),
	datac => \bloque_conteo|u_reg\(2),
	datad => \bloque_conteo|u_reg\(1),
	combout => \bloque_conteo|u_reg[2]~1_combout\);

-- Location: FF_X35_Y28_N13
\bloque_conteo|u_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_conteo|u_reg[2]~1_combout\,
	clrn => \ALT_INV_reset_n_cnt~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_conteo|u_reg\(2));

-- Location: LCCOMB_X27_Y28_N28
\disp_unidades|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_unidades|Mux6~0_combout\ = (\bloque_conteo|u_reg\(1) & (((\bloque_conteo|u_reg\(3))))) # (!\bloque_conteo|u_reg\(1) & (\bloque_conteo|u_reg\(2) $ (((!\bloque_conteo|u_reg\(3) & \bloque_conteo|u_reg\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100111001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|u_reg\(2),
	datab => \bloque_conteo|u_reg\(3),
	datac => \bloque_conteo|u_reg\(1),
	datad => \bloque_conteo|u_reg\(0),
	combout => \disp_unidades|Mux6~0_combout\);

-- Location: LCCOMB_X27_Y28_N22
\disp_unidades|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_unidades|Mux5~0_combout\ = (\bloque_conteo|u_reg\(2) & ((\bloque_conteo|u_reg\(3)) # (\bloque_conteo|u_reg\(1) $ (\bloque_conteo|u_reg\(0))))) # (!\bloque_conteo|u_reg\(2) & (\bloque_conteo|u_reg\(3) & (\bloque_conteo|u_reg\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|u_reg\(2),
	datab => \bloque_conteo|u_reg\(3),
	datac => \bloque_conteo|u_reg\(1),
	datad => \bloque_conteo|u_reg\(0),
	combout => \disp_unidades|Mux5~0_combout\);

-- Location: LCCOMB_X27_Y28_N0
\disp_unidades|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_unidades|Mux4~0_combout\ = (\bloque_conteo|u_reg\(2) & (\bloque_conteo|u_reg\(3))) # (!\bloque_conteo|u_reg\(2) & (\bloque_conteo|u_reg\(1) & ((\bloque_conteo|u_reg\(3)) # (!\bloque_conteo|u_reg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|u_reg\(2),
	datab => \bloque_conteo|u_reg\(3),
	datac => \bloque_conteo|u_reg\(1),
	datad => \bloque_conteo|u_reg\(0),
	combout => \disp_unidades|Mux4~0_combout\);

-- Location: LCCOMB_X27_Y28_N2
\disp_unidades|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_unidades|Mux3~0_combout\ = (\bloque_conteo|u_reg\(1) & ((\bloque_conteo|u_reg\(3)) # ((\bloque_conteo|u_reg\(2) & \bloque_conteo|u_reg\(0))))) # (!\bloque_conteo|u_reg\(1) & (\bloque_conteo|u_reg\(2) $ (((!\bloque_conteo|u_reg\(3) & 
-- \bloque_conteo|u_reg\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110100111001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|u_reg\(2),
	datab => \bloque_conteo|u_reg\(3),
	datac => \bloque_conteo|u_reg\(1),
	datad => \bloque_conteo|u_reg\(0),
	combout => \disp_unidades|Mux3~0_combout\);

-- Location: LCCOMB_X27_Y28_N20
\disp_unidades|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_unidades|Mux2~0_combout\ = (\bloque_conteo|u_reg\(0)) # ((\bloque_conteo|u_reg\(1) & ((\bloque_conteo|u_reg\(3)))) # (!\bloque_conteo|u_reg\(1) & (\bloque_conteo|u_reg\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|u_reg\(2),
	datab => \bloque_conteo|u_reg\(3),
	datac => \bloque_conteo|u_reg\(1),
	datad => \bloque_conteo|u_reg\(0),
	combout => \disp_unidades|Mux2~0_combout\);

-- Location: LCCOMB_X27_Y28_N10
\disp_unidades|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_unidades|Mux1~0_combout\ = (\bloque_conteo|u_reg\(2) & ((\bloque_conteo|u_reg\(3)) # ((\bloque_conteo|u_reg\(1) & \bloque_conteo|u_reg\(0))))) # (!\bloque_conteo|u_reg\(2) & ((\bloque_conteo|u_reg\(1)) # ((!\bloque_conteo|u_reg\(3) & 
-- \bloque_conteo|u_reg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100111011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|u_reg\(2),
	datab => \bloque_conteo|u_reg\(3),
	datac => \bloque_conteo|u_reg\(1),
	datad => \bloque_conteo|u_reg\(0),
	combout => \disp_unidades|Mux1~0_combout\);

-- Location: LCCOMB_X27_Y28_N12
\disp_unidades|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_unidades|Mux0~0_combout\ = (\bloque_conteo|u_reg\(2) & (!\bloque_conteo|u_reg\(3) & ((!\bloque_conteo|u_reg\(0)) # (!\bloque_conteo|u_reg\(1))))) # (!\bloque_conteo|u_reg\(2) & (\bloque_conteo|u_reg\(3) $ ((\bloque_conteo|u_reg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001011000110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|u_reg\(2),
	datab => \bloque_conteo|u_reg\(3),
	datac => \bloque_conteo|u_reg\(1),
	datad => \bloque_conteo|u_reg\(0),
	combout => \disp_unidades|Mux0~0_combout\);

-- Location: LCCOMB_X35_Y28_N26
\bloque_conteo|d_reg[0]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_conteo|d_reg[0]~2_combout\ = !\bloque_conteo|d_reg\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_conteo|d_reg\(0),
	combout => \bloque_conteo|d_reg[0]~2_combout\);

-- Location: LCCOMB_X35_Y28_N16
\bloque_conteo|Equal0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_conteo|Equal0~0_combout\ = (!\bloque_conteo|u_reg\(1) & (\bloque_conteo|u_reg\(0) & (\bloque_conteo|u_reg\(3) & !\bloque_conteo|u_reg\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|u_reg\(1),
	datab => \bloque_conteo|u_reg\(0),
	datac => \bloque_conteo|u_reg\(3),
	datad => \bloque_conteo|u_reg\(2),
	combout => \bloque_conteo|Equal0~0_combout\);

-- Location: FF_X35_Y28_N27
\bloque_conteo|d_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_conteo|d_reg[0]~2_combout\,
	clrn => \ALT_INV_reset_n_cnt~q\,
	ena => \bloque_conteo|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_conteo|d_reg\(0));

-- Location: LCCOMB_X35_Y28_N28
\bloque_conteo|d_reg~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_conteo|d_reg~1_combout\ = (\bloque_conteo|d_reg\(0) & (!\bloque_conteo|d_reg\(2) & !\bloque_conteo|d_reg\(1))) # (!\bloque_conteo|d_reg\(0) & ((\bloque_conteo|d_reg\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101001001010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|d_reg\(0),
	datab => \bloque_conteo|d_reg\(2),
	datac => \bloque_conteo|d_reg\(1),
	combout => \bloque_conteo|d_reg~1_combout\);

-- Location: FF_X35_Y28_N29
\bloque_conteo|d_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_conteo|d_reg~1_combout\,
	clrn => \ALT_INV_reset_n_cnt~q\,
	ena => \bloque_conteo|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_conteo|d_reg\(1));

-- Location: LCCOMB_X35_Y28_N8
\bloque_conteo|d_reg~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_conteo|d_reg~0_combout\ = (\bloque_conteo|d_reg\(0) & (!\bloque_conteo|d_reg\(2) & \bloque_conteo|d_reg\(1))) # (!\bloque_conteo|d_reg\(0) & (\bloque_conteo|d_reg\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|d_reg\(0),
	datac => \bloque_conteo|d_reg\(2),
	datad => \bloque_conteo|d_reg\(1),
	combout => \bloque_conteo|d_reg~0_combout\);

-- Location: FF_X35_Y28_N9
\bloque_conteo|d_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_conteo|d_reg~0_combout\,
	clrn => \ALT_INV_reset_n_cnt~q\,
	ena => \bloque_conteo|Equal0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_conteo|d_reg\(2));

-- Location: LCCOMB_X23_Y28_N0
\disp_decenas|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_decenas|Mux6~0_combout\ = (!\bloque_conteo|d_reg\(1) & (\bloque_conteo|d_reg\(2) $ (\bloque_conteo|d_reg\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|d_reg\(2),
	datac => \bloque_conteo|d_reg\(0),
	datad => \bloque_conteo|d_reg\(1),
	combout => \disp_decenas|Mux6~0_combout\);

-- Location: LCCOMB_X23_Y28_N6
\disp_decenas|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_decenas|Mux5~0_combout\ = (\bloque_conteo|d_reg\(2) & (\bloque_conteo|d_reg\(0) $ (\bloque_conteo|d_reg\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|d_reg\(2),
	datac => \bloque_conteo|d_reg\(0),
	datad => \bloque_conteo|d_reg\(1),
	combout => \disp_decenas|Mux5~0_combout\);

-- Location: LCCOMB_X23_Y28_N8
\disp_decenas|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_decenas|Mux4~0_combout\ = (!\bloque_conteo|d_reg\(2) & (!\bloque_conteo|d_reg\(0) & \bloque_conteo|d_reg\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|d_reg\(2),
	datac => \bloque_conteo|d_reg\(0),
	datad => \bloque_conteo|d_reg\(1),
	combout => \disp_decenas|Mux4~0_combout\);

-- Location: LCCOMB_X23_Y28_N2
\disp_decenas|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_decenas|Mux3~0_combout\ = (\bloque_conteo|d_reg\(2) & (\bloque_conteo|d_reg\(0) $ (!\bloque_conteo|d_reg\(1)))) # (!\bloque_conteo|d_reg\(2) & (\bloque_conteo|d_reg\(0) & !\bloque_conteo|d_reg\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|d_reg\(2),
	datac => \bloque_conteo|d_reg\(0),
	datad => \bloque_conteo|d_reg\(1),
	combout => \disp_decenas|Mux3~0_combout\);

-- Location: LCCOMB_X23_Y28_N12
\disp_decenas|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_decenas|Mux2~0_combout\ = (\bloque_conteo|d_reg\(0)) # ((\bloque_conteo|d_reg\(2) & !\bloque_conteo|d_reg\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|d_reg\(2),
	datac => \bloque_conteo|d_reg\(0),
	datad => \bloque_conteo|d_reg\(1),
	combout => \disp_decenas|Mux2~0_combout\);

-- Location: LCCOMB_X29_Y28_N0
\disp_decenas|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_decenas|Mux1~0_combout\ = (\bloque_conteo|d_reg\(2) & (\bloque_conteo|d_reg\(0) & \bloque_conteo|d_reg\(1))) # (!\bloque_conteo|d_reg\(2) & ((\bloque_conteo|d_reg\(0)) # (\bloque_conteo|d_reg\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|d_reg\(2),
	datac => \bloque_conteo|d_reg\(0),
	datad => \bloque_conteo|d_reg\(1),
	combout => \disp_decenas|Mux1~0_combout\);

-- Location: LCCOMB_X23_Y28_N14
\disp_decenas|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_decenas|Mux0~0_combout\ = (\bloque_conteo|d_reg\(2) & (\bloque_conteo|d_reg\(0) & \bloque_conteo|d_reg\(1))) # (!\bloque_conteo|d_reg\(2) & ((!\bloque_conteo|d_reg\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|d_reg\(2),
	datac => \bloque_conteo|d_reg\(0),
	datad => \bloque_conteo|d_reg\(1),
	combout => \disp_decenas|Mux0~0_combout\);

-- Location: LCCOMB_X36_Y28_N24
\bloque_conteo|m_reg[0]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_conteo|m_reg[0]~4_combout\ = !\bloque_conteo|m_reg\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \bloque_conteo|m_reg\(0),
	combout => \bloque_conteo|m_reg[0]~4_combout\);

-- Location: LCCOMB_X35_Y28_N6
\bloque_conteo|m_reg[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_conteo|m_reg[0]~0_combout\ = (\bloque_conteo|d_reg\(0) & (!\bloque_conteo|d_reg\(1) & (\bloque_conteo|d_reg\(2) & \bloque_conteo|Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|d_reg\(0),
	datab => \bloque_conteo|d_reg\(1),
	datac => \bloque_conteo|d_reg\(2),
	datad => \bloque_conteo|Equal0~0_combout\,
	combout => \bloque_conteo|m_reg[0]~0_combout\);

-- Location: FF_X36_Y28_N25
\bloque_conteo|m_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_conteo|m_reg[0]~4_combout\,
	clrn => \ALT_INV_reset_n_cnt~q\,
	ena => \bloque_conteo|m_reg[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_conteo|m_reg\(0));

-- Location: LCCOMB_X36_Y28_N8
\bloque_conteo|m_reg~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_conteo|m_reg~3_combout\ = (\bloque_conteo|m_reg\(2) & (\bloque_conteo|m_reg\(3) $ (((\bloque_conteo|m_reg\(0) & \bloque_conteo|m_reg\(1)))))) # (!\bloque_conteo|m_reg\(2) & (\bloque_conteo|m_reg\(3) & ((\bloque_conteo|m_reg\(1)) # 
-- (!\bloque_conteo|m_reg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|m_reg\(2),
	datab => \bloque_conteo|m_reg\(0),
	datac => \bloque_conteo|m_reg\(3),
	datad => \bloque_conteo|m_reg\(1),
	combout => \bloque_conteo|m_reg~3_combout\);

-- Location: FF_X36_Y28_N9
\bloque_conteo|m_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_conteo|m_reg~3_combout\,
	clrn => \ALT_INV_reset_n_cnt~q\,
	ena => \bloque_conteo|m_reg[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_conteo|m_reg\(3));

-- Location: LCCOMB_X36_Y28_N6
\bloque_conteo|m_reg~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_conteo|m_reg~1_combout\ = (\bloque_conteo|m_reg\(1) & (((!\bloque_conteo|m_reg\(0))))) # (!\bloque_conteo|m_reg\(1) & (\bloque_conteo|m_reg\(0) & ((\bloque_conteo|m_reg\(2)) # (!\bloque_conteo|m_reg\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|m_reg\(2),
	datab => \bloque_conteo|m_reg\(3),
	datac => \bloque_conteo|m_reg\(1),
	datad => \bloque_conteo|m_reg\(0),
	combout => \bloque_conteo|m_reg~1_combout\);

-- Location: FF_X36_Y28_N7
\bloque_conteo|m_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_conteo|m_reg~1_combout\,
	clrn => \ALT_INV_reset_n_cnt~q\,
	ena => \bloque_conteo|m_reg[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_conteo|m_reg\(1));

-- Location: LCCOMB_X35_Y28_N2
\bloque_conteo|m_reg[2]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_conteo|m_reg[2]~2_combout\ = \bloque_conteo|m_reg\(2) $ (((\bloque_conteo|m_reg\(1) & (\bloque_conteo|m_reg\(0) & \bloque_conteo|m_reg[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|m_reg\(1),
	datab => \bloque_conteo|m_reg\(0),
	datac => \bloque_conteo|m_reg\(2),
	datad => \bloque_conteo|m_reg[0]~0_combout\,
	combout => \bloque_conteo|m_reg[2]~2_combout\);

-- Location: FF_X35_Y28_N3
\bloque_conteo|m_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_conteo|m_reg[2]~2_combout\,
	clrn => \ALT_INV_reset_n_cnt~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_conteo|m_reg\(2));

-- Location: LCCOMB_X33_Y28_N0
\disp_minutos|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_minutos|Mux6~0_combout\ = (\bloque_conteo|m_reg\(1) & (((\bloque_conteo|m_reg\(3))))) # (!\bloque_conteo|m_reg\(1) & (\bloque_conteo|m_reg\(2) $ (((!\bloque_conteo|m_reg\(3) & \bloque_conteo|m_reg\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100111001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|m_reg\(2),
	datab => \bloque_conteo|m_reg\(3),
	datac => \bloque_conteo|m_reg\(1),
	datad => \bloque_conteo|m_reg\(0),
	combout => \disp_minutos|Mux6~0_combout\);

-- Location: LCCOMB_X33_Y28_N12
\disp_minutos|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_minutos|Mux5~0_combout\ = (\bloque_conteo|m_reg\(2) & ((\bloque_conteo|m_reg\(3)) # (\bloque_conteo|m_reg\(1) $ (\bloque_conteo|m_reg\(0))))) # (!\bloque_conteo|m_reg\(2) & (\bloque_conteo|m_reg\(3) & (\bloque_conteo|m_reg\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|m_reg\(2),
	datab => \bloque_conteo|m_reg\(3),
	datac => \bloque_conteo|m_reg\(1),
	datad => \bloque_conteo|m_reg\(0),
	combout => \disp_minutos|Mux5~0_combout\);

-- Location: LCCOMB_X33_Y28_N18
\disp_minutos|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_minutos|Mux4~0_combout\ = (\bloque_conteo|m_reg\(2) & (\bloque_conteo|m_reg\(3))) # (!\bloque_conteo|m_reg\(2) & (\bloque_conteo|m_reg\(1) & ((\bloque_conteo|m_reg\(3)) # (!\bloque_conteo|m_reg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|m_reg\(2),
	datab => \bloque_conteo|m_reg\(3),
	datac => \bloque_conteo|m_reg\(1),
	datad => \bloque_conteo|m_reg\(0),
	combout => \disp_minutos|Mux4~0_combout\);

-- Location: LCCOMB_X33_Y28_N2
\disp_minutos|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_minutos|Mux3~0_combout\ = (\bloque_conteo|m_reg\(1) & ((\bloque_conteo|m_reg\(3)) # ((\bloque_conteo|m_reg\(2) & \bloque_conteo|m_reg\(0))))) # (!\bloque_conteo|m_reg\(1) & (\bloque_conteo|m_reg\(2) $ (((!\bloque_conteo|m_reg\(3) & 
-- \bloque_conteo|m_reg\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110100111001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|m_reg\(2),
	datab => \bloque_conteo|m_reg\(3),
	datac => \bloque_conteo|m_reg\(1),
	datad => \bloque_conteo|m_reg\(0),
	combout => \disp_minutos|Mux3~0_combout\);

-- Location: LCCOMB_X33_Y28_N20
\disp_minutos|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_minutos|Mux2~0_combout\ = (\bloque_conteo|m_reg\(0)) # ((\bloque_conteo|m_reg\(1) & ((\bloque_conteo|m_reg\(3)))) # (!\bloque_conteo|m_reg\(1) & (\bloque_conteo|m_reg\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|m_reg\(2),
	datab => \bloque_conteo|m_reg\(3),
	datac => \bloque_conteo|m_reg\(1),
	datad => \bloque_conteo|m_reg\(0),
	combout => \disp_minutos|Mux2~0_combout\);

-- Location: LCCOMB_X33_Y28_N22
\disp_minutos|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_minutos|Mux1~0_combout\ = (\bloque_conteo|m_reg\(2) & ((\bloque_conteo|m_reg\(3)) # ((\bloque_conteo|m_reg\(1) & \bloque_conteo|m_reg\(0))))) # (!\bloque_conteo|m_reg\(2) & ((\bloque_conteo|m_reg\(1)) # ((!\bloque_conteo|m_reg\(3) & 
-- \bloque_conteo|m_reg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100111011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|m_reg\(2),
	datab => \bloque_conteo|m_reg\(3),
	datac => \bloque_conteo|m_reg\(1),
	datad => \bloque_conteo|m_reg\(0),
	combout => \disp_minutos|Mux1~0_combout\);

-- Location: LCCOMB_X36_Y28_N26
\disp_minutos|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \disp_minutos|Mux0~0_combout\ = (\bloque_conteo|m_reg\(2) & (!\bloque_conteo|m_reg\(3) & ((!\bloque_conteo|m_reg\(1)) # (!\bloque_conteo|m_reg\(0))))) # (!\bloque_conteo|m_reg\(2) & ((\bloque_conteo|m_reg\(3) $ (\bloque_conteo|m_reg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_conteo|m_reg\(2),
	datab => \bloque_conteo|m_reg\(0),
	datac => \bloque_conteo|m_reg\(3),
	datad => \bloque_conteo|m_reg\(1),
	combout => \disp_minutos|Mux0~0_combout\);

ww_seg_uni(0) <= \seg_uni[0]~output_o\;

ww_seg_uni(1) <= \seg_uni[1]~output_o\;

ww_seg_uni(2) <= \seg_uni[2]~output_o\;

ww_seg_uni(3) <= \seg_uni[3]~output_o\;

ww_seg_uni(4) <= \seg_uni[4]~output_o\;

ww_seg_uni(5) <= \seg_uni[5]~output_o\;

ww_seg_uni(6) <= \seg_uni[6]~output_o\;

ww_seg_dec(0) <= \seg_dec[0]~output_o\;

ww_seg_dec(1) <= \seg_dec[1]~output_o\;

ww_seg_dec(2) <= \seg_dec[2]~output_o\;

ww_seg_dec(3) <= \seg_dec[3]~output_o\;

ww_seg_dec(4) <= \seg_dec[4]~output_o\;

ww_seg_dec(5) <= \seg_dec[5]~output_o\;

ww_seg_dec(6) <= \seg_dec[6]~output_o\;

ww_seg_min(0) <= \seg_min[0]~output_o\;

ww_seg_min(1) <= \seg_min[1]~output_o\;

ww_seg_min(2) <= \seg_min[2]~output_o\;

ww_seg_min(3) <= \seg_min[3]~output_o\;

ww_seg_min(4) <= \seg_min[4]~output_o\;

ww_seg_min(5) <= \seg_min[5]~output_o\;

ww_seg_min(6) <= \seg_min[6]~output_o\;

ww_seg_min(7) <= \seg_min[7]~output_o\;
END structure;


