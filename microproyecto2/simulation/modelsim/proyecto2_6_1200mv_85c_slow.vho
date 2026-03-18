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

-- DATE "03/18/2026 12:31:45"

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

ENTITY 	proyecto2 IS
    PORT (
	clk_in : IN std_logic;
	start_btn : IN std_logic;
	stop_btn : IN std_logic;
	reset_btn : IN std_logic;
	disp_uni : BUFFER std_logic_vector(6 DOWNTO 0);
	disp_dec : BUFFER std_logic_vector(6 DOWNTO 0);
	disp_min : BUFFER std_logic_vector(7 DOWNTO 0)
	);
END proyecto2;

-- Design Ports Information
-- disp_uni[0]	=>  Location: PIN_A13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_uni[1]	=>  Location: PIN_B13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_uni[2]	=>  Location: PIN_C13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_uni[3]	=>  Location: PIN_A14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_uni[4]	=>  Location: PIN_B14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_uni[5]	=>  Location: PIN_E14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_uni[6]	=>  Location: PIN_A15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_dec[0]	=>  Location: PIN_D15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_dec[1]	=>  Location: PIN_A16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_dec[2]	=>  Location: PIN_B16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_dec[3]	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_dec[4]	=>  Location: PIN_A17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_dec[5]	=>  Location: PIN_B17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_dec[6]	=>  Location: PIN_F14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_min[0]	=>  Location: PIN_B18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_min[1]	=>  Location: PIN_F15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_min[2]	=>  Location: PIN_A19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_min[3]	=>  Location: PIN_B19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_min[4]	=>  Location: PIN_C19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_min[5]	=>  Location: PIN_D19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_min[6]	=>  Location: PIN_G15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- disp_min[7]	=>  Location: PIN_G16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset_btn	=>  Location: PIN_H2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- stop_btn	=>  Location: PIN_G3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- start_btn	=>  Location: PIN_F1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk_in	=>  Location: PIN_G21,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF proyecto2 IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk_in : std_logic;
SIGNAL ww_start_btn : std_logic;
SIGNAL ww_stop_btn : std_logic;
SIGNAL ww_reset_btn : std_logic;
SIGNAL ww_disp_uni : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_disp_dec : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_disp_min : std_logic_vector(7 DOWNTO 0);
SIGNAL \comb~0clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \clk_in~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \disp_uni[0]~output_o\ : std_logic;
SIGNAL \disp_uni[1]~output_o\ : std_logic;
SIGNAL \disp_uni[2]~output_o\ : std_logic;
SIGNAL \disp_uni[3]~output_o\ : std_logic;
SIGNAL \disp_uni[4]~output_o\ : std_logic;
SIGNAL \disp_uni[5]~output_o\ : std_logic;
SIGNAL \disp_uni[6]~output_o\ : std_logic;
SIGNAL \disp_dec[0]~output_o\ : std_logic;
SIGNAL \disp_dec[1]~output_o\ : std_logic;
SIGNAL \disp_dec[2]~output_o\ : std_logic;
SIGNAL \disp_dec[3]~output_o\ : std_logic;
SIGNAL \disp_dec[4]~output_o\ : std_logic;
SIGNAL \disp_dec[5]~output_o\ : std_logic;
SIGNAL \disp_dec[6]~output_o\ : std_logic;
SIGNAL \disp_min[0]~output_o\ : std_logic;
SIGNAL \disp_min[1]~output_o\ : std_logic;
SIGNAL \disp_min[2]~output_o\ : std_logic;
SIGNAL \disp_min[3]~output_o\ : std_logic;
SIGNAL \disp_min[4]~output_o\ : std_logic;
SIGNAL \disp_min[5]~output_o\ : std_logic;
SIGNAL \disp_min[6]~output_o\ : std_logic;
SIGNAL \disp_min[7]~output_o\ : std_logic;
SIGNAL \clk_in~input_o\ : std_logic;
SIGNAL \reset_btn~input_o\ : std_logic;
SIGNAL \stop_btn~input_o\ : std_logic;
SIGNAL \start_btn~input_o\ : std_logic;
SIGNAL \run_count~0_combout\ : std_logic;
SIGNAL \run_count~q\ : std_logic;
SIGNAL \clk_in~inputclkctrl_outclk\ : std_logic;
SIGNAL \gen_clk|contador[0]~32_combout\ : std_logic;
SIGNAL \gen_clk|LessThan0~0_combout\ : std_logic;
SIGNAL \gen_clk|LessThan0~1_combout\ : std_logic;
SIGNAL \gen_clk|LessThan0~5_combout\ : std_logic;
SIGNAL \gen_clk|LessThan0~6_combout\ : std_logic;
SIGNAL \gen_clk|LessThan0~7_combout\ : std_logic;
SIGNAL \gen_clk|LessThan0~8_combout\ : std_logic;
SIGNAL \gen_clk|LessThan0~3_combout\ : std_logic;
SIGNAL \gen_clk|LessThan0~4_combout\ : std_logic;
SIGNAL \gen_clk|LessThan0~2_combout\ : std_logic;
SIGNAL \gen_clk|LessThan0~9_combout\ : std_logic;
SIGNAL \gen_clk|LessThan0~10_combout\ : std_logic;
SIGNAL \gen_clk|contador[0]~33\ : std_logic;
SIGNAL \gen_clk|contador[1]~34_combout\ : std_logic;
SIGNAL \gen_clk|contador[1]~35\ : std_logic;
SIGNAL \gen_clk|contador[2]~36_combout\ : std_logic;
SIGNAL \gen_clk|contador[2]~37\ : std_logic;
SIGNAL \gen_clk|contador[3]~38_combout\ : std_logic;
SIGNAL \gen_clk|contador[3]~39\ : std_logic;
SIGNAL \gen_clk|contador[4]~40_combout\ : std_logic;
SIGNAL \gen_clk|contador[4]~41\ : std_logic;
SIGNAL \gen_clk|contador[5]~42_combout\ : std_logic;
SIGNAL \gen_clk|contador[5]~43\ : std_logic;
SIGNAL \gen_clk|contador[6]~44_combout\ : std_logic;
SIGNAL \gen_clk|contador[6]~45\ : std_logic;
SIGNAL \gen_clk|contador[7]~46_combout\ : std_logic;
SIGNAL \gen_clk|contador[7]~47\ : std_logic;
SIGNAL \gen_clk|contador[8]~48_combout\ : std_logic;
SIGNAL \gen_clk|contador[8]~49\ : std_logic;
SIGNAL \gen_clk|contador[9]~50_combout\ : std_logic;
SIGNAL \gen_clk|contador[9]~51\ : std_logic;
SIGNAL \gen_clk|contador[10]~52_combout\ : std_logic;
SIGNAL \gen_clk|contador[10]~53\ : std_logic;
SIGNAL \gen_clk|contador[11]~54_combout\ : std_logic;
SIGNAL \gen_clk|contador[11]~55\ : std_logic;
SIGNAL \gen_clk|contador[12]~56_combout\ : std_logic;
SIGNAL \gen_clk|contador[12]~57\ : std_logic;
SIGNAL \gen_clk|contador[13]~58_combout\ : std_logic;
SIGNAL \gen_clk|contador[13]~59\ : std_logic;
SIGNAL \gen_clk|contador[14]~60_combout\ : std_logic;
SIGNAL \gen_clk|contador[14]~61\ : std_logic;
SIGNAL \gen_clk|contador[15]~62_combout\ : std_logic;
SIGNAL \gen_clk|contador[15]~63\ : std_logic;
SIGNAL \gen_clk|contador[16]~64_combout\ : std_logic;
SIGNAL \gen_clk|contador[16]~65\ : std_logic;
SIGNAL \gen_clk|contador[17]~66_combout\ : std_logic;
SIGNAL \gen_clk|contador[17]~67\ : std_logic;
SIGNAL \gen_clk|contador[18]~68_combout\ : std_logic;
SIGNAL \gen_clk|contador[18]~69\ : std_logic;
SIGNAL \gen_clk|contador[19]~70_combout\ : std_logic;
SIGNAL \gen_clk|contador[19]~71\ : std_logic;
SIGNAL \gen_clk|contador[20]~72_combout\ : std_logic;
SIGNAL \gen_clk|contador[20]~73\ : std_logic;
SIGNAL \gen_clk|contador[21]~74_combout\ : std_logic;
SIGNAL \gen_clk|contador[21]~75\ : std_logic;
SIGNAL \gen_clk|contador[22]~76_combout\ : std_logic;
SIGNAL \gen_clk|contador[22]~77\ : std_logic;
SIGNAL \gen_clk|contador[23]~78_combout\ : std_logic;
SIGNAL \gen_clk|contador[23]~79\ : std_logic;
SIGNAL \gen_clk|contador[24]~80_combout\ : std_logic;
SIGNAL \gen_clk|contador[24]~81\ : std_logic;
SIGNAL \gen_clk|contador[25]~82_combout\ : std_logic;
SIGNAL \gen_clk|contador[25]~83\ : std_logic;
SIGNAL \gen_clk|contador[26]~84_combout\ : std_logic;
SIGNAL \gen_clk|contador[26]~85\ : std_logic;
SIGNAL \gen_clk|contador[27]~86_combout\ : std_logic;
SIGNAL \gen_clk|contador[27]~87\ : std_logic;
SIGNAL \gen_clk|contador[28]~88_combout\ : std_logic;
SIGNAL \gen_clk|contador[28]~89\ : std_logic;
SIGNAL \gen_clk|contador[29]~90_combout\ : std_logic;
SIGNAL \gen_clk|contador[29]~91\ : std_logic;
SIGNAL \gen_clk|contador[30]~92_combout\ : std_logic;
SIGNAL \gen_clk|contador[30]~93\ : std_logic;
SIGNAL \gen_clk|contador[31]~94_combout\ : std_logic;
SIGNAL \gen_clk|clk_aux~0_combout\ : std_logic;
SIGNAL \gen_clk|clk_aux~feeder_combout\ : std_logic;
SIGNAL \gen_clk|clk_aux~q\ : std_logic;
SIGNAL \comb~0_combout\ : std_logic;
SIGNAL \comb~0clkctrl_outclk\ : std_logic;
SIGNAL \bloque_contador|unidades_seg~1_combout\ : std_logic;
SIGNAL \bloque_contador|unidades_seg~3_combout\ : std_logic;
SIGNAL \bloque_contador|unidades_seg~0_combout\ : std_logic;
SIGNAL \bloque_contador|unidades_seg~2_combout\ : std_logic;
SIGNAL \display_u|Mux6~0_combout\ : std_logic;
SIGNAL \display_u|Mux5~0_combout\ : std_logic;
SIGNAL \display_u|Mux4~0_combout\ : std_logic;
SIGNAL \display_u|Mux3~0_combout\ : std_logic;
SIGNAL \display_u|Mux2~0_combout\ : std_logic;
SIGNAL \display_u|Mux1~0_combout\ : std_logic;
SIGNAL \display_u|Mux0~0_combout\ : std_logic;
SIGNAL \bloque_contador|decenas_seg~2_combout\ : std_logic;
SIGNAL \bloque_contador|LessThan0~0_combout\ : std_logic;
SIGNAL \bloque_contador|decenas_seg~0_combout\ : std_logic;
SIGNAL \bloque_contador|decenas_seg~1_combout\ : std_logic;
SIGNAL \display_d|Mux6~0_combout\ : std_logic;
SIGNAL \display_d|Mux5~0_combout\ : std_logic;
SIGNAL \display_d|Mux4~0_combout\ : std_logic;
SIGNAL \display_d|Mux3~0_combout\ : std_logic;
SIGNAL \display_d|Mux2~0_combout\ : std_logic;
SIGNAL \display_d|Mux1~0_combout\ : std_logic;
SIGNAL \display_d|Mux0~0_combout\ : std_logic;
SIGNAL \bloque_contador|minutos_cnt~3_combout\ : std_logic;
SIGNAL \bloque_contador|minutos_cnt[3]~1_combout\ : std_logic;
SIGNAL \bloque_contador|minutos_cnt~4_combout\ : std_logic;
SIGNAL \bloque_contador|minutos_cnt~0_combout\ : std_logic;
SIGNAL \bloque_contador|minutos_cnt~2_combout\ : std_logic;
SIGNAL \display_m|Mux6~0_combout\ : std_logic;
SIGNAL \display_m|Mux5~0_combout\ : std_logic;
SIGNAL \display_m|Mux4~0_combout\ : std_logic;
SIGNAL \display_m|Mux3~0_combout\ : std_logic;
SIGNAL \display_m|Mux2~0_combout\ : std_logic;
SIGNAL \display_m|Mux1~0_combout\ : std_logic;
SIGNAL \display_m|Mux0~0_combout\ : std_logic;
SIGNAL \gen_clk|contador\ : std_logic_vector(31 DOWNTO 0);
SIGNAL \bloque_contador|unidades_seg\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \bloque_contador|minutos_cnt\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \bloque_contador|decenas_seg\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \bloque_contador|ALT_INV_LessThan0~0_combout\ : std_logic;
SIGNAL \display_m|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \display_u|ALT_INV_Mux0~0_combout\ : std_logic;

BEGIN

ww_clk_in <= clk_in;
ww_start_btn <= start_btn;
ww_stop_btn <= stop_btn;
ww_reset_btn <= reset_btn;
disp_uni <= ww_disp_uni;
disp_dec <= ww_disp_dec;
disp_min <= ww_disp_min;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\comb~0clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \comb~0_combout\);

\clk_in~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk_in~input_o\);
\bloque_contador|ALT_INV_LessThan0~0_combout\ <= NOT \bloque_contador|LessThan0~0_combout\;
\display_m|ALT_INV_Mux0~0_combout\ <= NOT \display_m|Mux0~0_combout\;
\display_u|ALT_INV_Mux0~0_combout\ <= NOT \display_u|Mux0~0_combout\;

-- Location: IOOBUF_X21_Y29_N2
\disp_uni[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_u|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \disp_uni[0]~output_o\);

-- Location: IOOBUF_X21_Y29_N9
\disp_uni[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_u|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \disp_uni[1]~output_o\);

-- Location: IOOBUF_X23_Y29_N2
\disp_uni[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_u|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \disp_uni[2]~output_o\);

-- Location: IOOBUF_X23_Y29_N23
\disp_uni[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_u|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \disp_uni[3]~output_o\);

-- Location: IOOBUF_X23_Y29_N30
\disp_uni[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_u|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \disp_uni[4]~output_o\);

-- Location: IOOBUF_X28_Y29_N16
\disp_uni[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_u|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \disp_uni[5]~output_o\);

-- Location: IOOBUF_X26_Y29_N23
\disp_uni[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_u|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \disp_uni[6]~output_o\);

-- Location: IOOBUF_X32_Y29_N30
\disp_dec[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_d|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \disp_dec[0]~output_o\);

-- Location: IOOBUF_X30_Y29_N30
\disp_dec[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_d|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \disp_dec[1]~output_o\);

-- Location: IOOBUF_X28_Y29_N2
\disp_dec[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_d|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \disp_dec[2]~output_o\);

-- Location: IOOBUF_X30_Y29_N2
\disp_dec[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_d|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \disp_dec[3]~output_o\);

-- Location: IOOBUF_X30_Y29_N16
\disp_dec[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_d|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \disp_dec[4]~output_o\);

-- Location: IOOBUF_X30_Y29_N23
\disp_dec[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_d|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \disp_dec[5]~output_o\);

-- Location: IOOBUF_X37_Y29_N2
\disp_dec[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_d|Mux0~0_combout\,
	devoe => ww_devoe,
	o => \disp_dec[6]~output_o\);

-- Location: IOOBUF_X32_Y29_N23
\disp_min[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_m|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \disp_min[0]~output_o\);

-- Location: IOOBUF_X39_Y29_N16
\disp_min[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_m|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \disp_min[1]~output_o\);

-- Location: IOOBUF_X32_Y29_N9
\disp_min[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_m|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \disp_min[2]~output_o\);

-- Location: IOOBUF_X32_Y29_N2
\disp_min[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_m|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \disp_min[3]~output_o\);

-- Location: IOOBUF_X37_Y29_N23
\disp_min[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_m|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \disp_min[4]~output_o\);

-- Location: IOOBUF_X37_Y29_N30
\disp_min[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_m|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \disp_min[5]~output_o\);

-- Location: IOOBUF_X39_Y29_N30
\disp_min[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \display_m|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \disp_min[6]~output_o\);

-- Location: IOOBUF_X39_Y29_N23
\disp_min[7]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \disp_min[7]~output_o\);

-- Location: IOIBUF_X41_Y15_N1
\clk_in~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk_in,
	o => \clk_in~input_o\);

-- Location: IOIBUF_X0_Y21_N8
\reset_btn~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset_btn,
	o => \reset_btn~input_o\);

-- Location: IOIBUF_X0_Y23_N15
\stop_btn~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_stop_btn,
	o => \stop_btn~input_o\);

-- Location: IOIBUF_X0_Y23_N1
\start_btn~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_start_btn,
	o => \start_btn~input_o\);

-- Location: LCCOMB_X14_Y14_N26
\run_count~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \run_count~0_combout\ = (\reset_btn~input_o\ & (\stop_btn~input_o\ & ((\run_count~q\) # (!\start_btn~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset_btn~input_o\,
	datab => \stop_btn~input_o\,
	datac => \run_count~q\,
	datad => \start_btn~input_o\,
	combout => \run_count~0_combout\);

-- Location: FF_X14_Y14_N27
run_count : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~input_o\,
	d => \run_count~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \run_count~q\);

-- Location: CLKCTRL_G9
\clk_in~inputclkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk_in~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk_in~inputclkctrl_outclk\);

-- Location: LCCOMB_X15_Y14_N0
\gen_clk|contador[0]~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[0]~32_combout\ = \gen_clk|contador\(0) $ (VCC)
-- \gen_clk|contador[0]~33\ = CARRY(\gen_clk|contador\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(0),
	datad => VCC,
	combout => \gen_clk|contador[0]~32_combout\,
	cout => \gen_clk|contador[0]~33\);

-- Location: LCCOMB_X14_Y14_N16
\gen_clk|LessThan0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|LessThan0~0_combout\ = (!\gen_clk|contador\(28) & (!\gen_clk|contador\(25) & (!\gen_clk|contador\(27) & !\gen_clk|contador\(26))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(28),
	datab => \gen_clk|contador\(25),
	datac => \gen_clk|contador\(27),
	datad => \gen_clk|contador\(26),
	combout => \gen_clk|LessThan0~0_combout\);

-- Location: LCCOMB_X14_Y14_N14
\gen_clk|LessThan0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|LessThan0~1_combout\ = (!\gen_clk|contador\(30) & (!\gen_clk|contador\(29) & (!\gen_clk|contador\(24) & \gen_clk|LessThan0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(30),
	datab => \gen_clk|contador\(29),
	datac => \gen_clk|contador\(24),
	datad => \gen_clk|LessThan0~0_combout\,
	combout => \gen_clk|LessThan0~1_combout\);

-- Location: LCCOMB_X14_Y14_N4
\gen_clk|LessThan0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|LessThan0~5_combout\ = (((!\gen_clk|contador\(14)) # (!\gen_clk|contador\(13))) # (!\gen_clk|contador\(12))) # (!\gen_clk|contador\(11))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(11),
	datab => \gen_clk|contador\(12),
	datac => \gen_clk|contador\(13),
	datad => \gen_clk|contador\(14),
	combout => \gen_clk|LessThan0~5_combout\);

-- Location: LCCOMB_X14_Y14_N20
\gen_clk|LessThan0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|LessThan0~6_combout\ = (!\gen_clk|contador\(6) & (!\gen_clk|contador\(8) & (!\gen_clk|contador\(7) & !\gen_clk|contador\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(6),
	datab => \gen_clk|contador\(8),
	datac => \gen_clk|contador\(7),
	datad => \gen_clk|contador\(9),
	combout => \gen_clk|LessThan0~6_combout\);

-- Location: LCCOMB_X14_Y14_N10
\gen_clk|LessThan0~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|LessThan0~7_combout\ = (\gen_clk|LessThan0~5_combout\) # ((!\gen_clk|contador\(10) & \gen_clk|LessThan0~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(10),
	datac => \gen_clk|LessThan0~5_combout\,
	datad => \gen_clk|LessThan0~6_combout\,
	combout => \gen_clk|LessThan0~7_combout\);

-- Location: LCCOMB_X14_Y14_N28
\gen_clk|LessThan0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|LessThan0~8_combout\ = (!\gen_clk|contador\(15) & !\gen_clk|contador\(17))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \gen_clk|contador\(15),
	datad => \gen_clk|contador\(17),
	combout => \gen_clk|LessThan0~8_combout\);

-- Location: LCCOMB_X14_Y14_N6
\gen_clk|LessThan0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|LessThan0~3_combout\ = (((!\gen_clk|contador\(17) & !\gen_clk|contador\(16))) # (!\gen_clk|contador\(18))) # (!\gen_clk|contador\(19))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(17),
	datab => \gen_clk|contador\(16),
	datac => \gen_clk|contador\(19),
	datad => \gen_clk|contador\(18),
	combout => \gen_clk|LessThan0~3_combout\);

-- Location: LCCOMB_X14_Y14_N22
\gen_clk|LessThan0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|LessThan0~4_combout\ = (((\gen_clk|LessThan0~3_combout\) # (!\gen_clk|contador\(20))) # (!\gen_clk|contador\(22))) # (!\gen_clk|contador\(21))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(21),
	datab => \gen_clk|contador\(22),
	datac => \gen_clk|contador\(20),
	datad => \gen_clk|LessThan0~3_combout\,
	combout => \gen_clk|LessThan0~4_combout\);

-- Location: LCCOMB_X14_Y14_N18
\gen_clk|LessThan0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|LessThan0~2_combout\ = (!\gen_clk|contador\(30) & (!\gen_clk|contador\(23) & (!\gen_clk|contador\(29) & \gen_clk|LessThan0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(30),
	datab => \gen_clk|contador\(23),
	datac => \gen_clk|contador\(29),
	datad => \gen_clk|LessThan0~0_combout\,
	combout => \gen_clk|LessThan0~2_combout\);

-- Location: LCCOMB_X14_Y14_N24
\gen_clk|LessThan0~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|LessThan0~9_combout\ = (\gen_clk|LessThan0~2_combout\ & ((\gen_clk|LessThan0~4_combout\) # ((\gen_clk|LessThan0~7_combout\ & \gen_clk|LessThan0~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|LessThan0~7_combout\,
	datab => \gen_clk|LessThan0~8_combout\,
	datac => \gen_clk|LessThan0~4_combout\,
	datad => \gen_clk|LessThan0~2_combout\,
	combout => \gen_clk|LessThan0~9_combout\);

-- Location: LCCOMB_X14_Y14_N30
\gen_clk|LessThan0~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|LessThan0~10_combout\ = (!\gen_clk|contador\(31) & (!\gen_clk|LessThan0~1_combout\ & !\gen_clk|LessThan0~9_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(31),
	datac => \gen_clk|LessThan0~1_combout\,
	datad => \gen_clk|LessThan0~9_combout\,
	combout => \gen_clk|LessThan0~10_combout\);

-- Location: FF_X15_Y14_N1
\gen_clk|contador[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[0]~32_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(0));

-- Location: LCCOMB_X15_Y14_N2
\gen_clk|contador[1]~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[1]~34_combout\ = (\gen_clk|contador\(1) & (!\gen_clk|contador[0]~33\)) # (!\gen_clk|contador\(1) & ((\gen_clk|contador[0]~33\) # (GND)))
-- \gen_clk|contador[1]~35\ = CARRY((!\gen_clk|contador[0]~33\) # (!\gen_clk|contador\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(1),
	datad => VCC,
	cin => \gen_clk|contador[0]~33\,
	combout => \gen_clk|contador[1]~34_combout\,
	cout => \gen_clk|contador[1]~35\);

-- Location: FF_X15_Y14_N3
\gen_clk|contador[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[1]~34_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(1));

-- Location: LCCOMB_X15_Y14_N4
\gen_clk|contador[2]~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[2]~36_combout\ = (\gen_clk|contador\(2) & (\gen_clk|contador[1]~35\ $ (GND))) # (!\gen_clk|contador\(2) & (!\gen_clk|contador[1]~35\ & VCC))
-- \gen_clk|contador[2]~37\ = CARRY((\gen_clk|contador\(2) & !\gen_clk|contador[1]~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(2),
	datad => VCC,
	cin => \gen_clk|contador[1]~35\,
	combout => \gen_clk|contador[2]~36_combout\,
	cout => \gen_clk|contador[2]~37\);

-- Location: FF_X15_Y14_N5
\gen_clk|contador[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[2]~36_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(2));

-- Location: LCCOMB_X15_Y14_N6
\gen_clk|contador[3]~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[3]~38_combout\ = (\gen_clk|contador\(3) & (!\gen_clk|contador[2]~37\)) # (!\gen_clk|contador\(3) & ((\gen_clk|contador[2]~37\) # (GND)))
-- \gen_clk|contador[3]~39\ = CARRY((!\gen_clk|contador[2]~37\) # (!\gen_clk|contador\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(3),
	datad => VCC,
	cin => \gen_clk|contador[2]~37\,
	combout => \gen_clk|contador[3]~38_combout\,
	cout => \gen_clk|contador[3]~39\);

-- Location: FF_X15_Y14_N7
\gen_clk|contador[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[3]~38_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(3));

-- Location: LCCOMB_X15_Y14_N8
\gen_clk|contador[4]~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[4]~40_combout\ = (\gen_clk|contador\(4) & (\gen_clk|contador[3]~39\ $ (GND))) # (!\gen_clk|contador\(4) & (!\gen_clk|contador[3]~39\ & VCC))
-- \gen_clk|contador[4]~41\ = CARRY((\gen_clk|contador\(4) & !\gen_clk|contador[3]~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(4),
	datad => VCC,
	cin => \gen_clk|contador[3]~39\,
	combout => \gen_clk|contador[4]~40_combout\,
	cout => \gen_clk|contador[4]~41\);

-- Location: FF_X15_Y14_N9
\gen_clk|contador[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[4]~40_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(4));

-- Location: LCCOMB_X15_Y14_N10
\gen_clk|contador[5]~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[5]~42_combout\ = (\gen_clk|contador\(5) & (!\gen_clk|contador[4]~41\)) # (!\gen_clk|contador\(5) & ((\gen_clk|contador[4]~41\) # (GND)))
-- \gen_clk|contador[5]~43\ = CARRY((!\gen_clk|contador[4]~41\) # (!\gen_clk|contador\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(5),
	datad => VCC,
	cin => \gen_clk|contador[4]~41\,
	combout => \gen_clk|contador[5]~42_combout\,
	cout => \gen_clk|contador[5]~43\);

-- Location: FF_X15_Y14_N11
\gen_clk|contador[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[5]~42_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(5));

-- Location: LCCOMB_X15_Y14_N12
\gen_clk|contador[6]~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[6]~44_combout\ = (\gen_clk|contador\(6) & (\gen_clk|contador[5]~43\ $ (GND))) # (!\gen_clk|contador\(6) & (!\gen_clk|contador[5]~43\ & VCC))
-- \gen_clk|contador[6]~45\ = CARRY((\gen_clk|contador\(6) & !\gen_clk|contador[5]~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(6),
	datad => VCC,
	cin => \gen_clk|contador[5]~43\,
	combout => \gen_clk|contador[6]~44_combout\,
	cout => \gen_clk|contador[6]~45\);

-- Location: FF_X15_Y14_N13
\gen_clk|contador[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[6]~44_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(6));

-- Location: LCCOMB_X15_Y14_N14
\gen_clk|contador[7]~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[7]~46_combout\ = (\gen_clk|contador\(7) & (!\gen_clk|contador[6]~45\)) # (!\gen_clk|contador\(7) & ((\gen_clk|contador[6]~45\) # (GND)))
-- \gen_clk|contador[7]~47\ = CARRY((!\gen_clk|contador[6]~45\) # (!\gen_clk|contador\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(7),
	datad => VCC,
	cin => \gen_clk|contador[6]~45\,
	combout => \gen_clk|contador[7]~46_combout\,
	cout => \gen_clk|contador[7]~47\);

-- Location: FF_X15_Y14_N15
\gen_clk|contador[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[7]~46_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(7));

-- Location: LCCOMB_X15_Y14_N16
\gen_clk|contador[8]~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[8]~48_combout\ = (\gen_clk|contador\(8) & (\gen_clk|contador[7]~47\ $ (GND))) # (!\gen_clk|contador\(8) & (!\gen_clk|contador[7]~47\ & VCC))
-- \gen_clk|contador[8]~49\ = CARRY((\gen_clk|contador\(8) & !\gen_clk|contador[7]~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(8),
	datad => VCC,
	cin => \gen_clk|contador[7]~47\,
	combout => \gen_clk|contador[8]~48_combout\,
	cout => \gen_clk|contador[8]~49\);

-- Location: FF_X15_Y14_N17
\gen_clk|contador[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[8]~48_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(8));

-- Location: LCCOMB_X15_Y14_N18
\gen_clk|contador[9]~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[9]~50_combout\ = (\gen_clk|contador\(9) & (!\gen_clk|contador[8]~49\)) # (!\gen_clk|contador\(9) & ((\gen_clk|contador[8]~49\) # (GND)))
-- \gen_clk|contador[9]~51\ = CARRY((!\gen_clk|contador[8]~49\) # (!\gen_clk|contador\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(9),
	datad => VCC,
	cin => \gen_clk|contador[8]~49\,
	combout => \gen_clk|contador[9]~50_combout\,
	cout => \gen_clk|contador[9]~51\);

-- Location: FF_X15_Y14_N19
\gen_clk|contador[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[9]~50_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(9));

-- Location: LCCOMB_X15_Y14_N20
\gen_clk|contador[10]~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[10]~52_combout\ = (\gen_clk|contador\(10) & (\gen_clk|contador[9]~51\ $ (GND))) # (!\gen_clk|contador\(10) & (!\gen_clk|contador[9]~51\ & VCC))
-- \gen_clk|contador[10]~53\ = CARRY((\gen_clk|contador\(10) & !\gen_clk|contador[9]~51\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(10),
	datad => VCC,
	cin => \gen_clk|contador[9]~51\,
	combout => \gen_clk|contador[10]~52_combout\,
	cout => \gen_clk|contador[10]~53\);

-- Location: FF_X15_Y14_N21
\gen_clk|contador[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[10]~52_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(10));

-- Location: LCCOMB_X15_Y14_N22
\gen_clk|contador[11]~54\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[11]~54_combout\ = (\gen_clk|contador\(11) & (!\gen_clk|contador[10]~53\)) # (!\gen_clk|contador\(11) & ((\gen_clk|contador[10]~53\) # (GND)))
-- \gen_clk|contador[11]~55\ = CARRY((!\gen_clk|contador[10]~53\) # (!\gen_clk|contador\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(11),
	datad => VCC,
	cin => \gen_clk|contador[10]~53\,
	combout => \gen_clk|contador[11]~54_combout\,
	cout => \gen_clk|contador[11]~55\);

-- Location: FF_X15_Y14_N23
\gen_clk|contador[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[11]~54_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(11));

-- Location: LCCOMB_X15_Y14_N24
\gen_clk|contador[12]~56\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[12]~56_combout\ = (\gen_clk|contador\(12) & (\gen_clk|contador[11]~55\ $ (GND))) # (!\gen_clk|contador\(12) & (!\gen_clk|contador[11]~55\ & VCC))
-- \gen_clk|contador[12]~57\ = CARRY((\gen_clk|contador\(12) & !\gen_clk|contador[11]~55\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(12),
	datad => VCC,
	cin => \gen_clk|contador[11]~55\,
	combout => \gen_clk|contador[12]~56_combout\,
	cout => \gen_clk|contador[12]~57\);

-- Location: FF_X15_Y14_N25
\gen_clk|contador[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[12]~56_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(12));

-- Location: LCCOMB_X15_Y14_N26
\gen_clk|contador[13]~58\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[13]~58_combout\ = (\gen_clk|contador\(13) & (!\gen_clk|contador[12]~57\)) # (!\gen_clk|contador\(13) & ((\gen_clk|contador[12]~57\) # (GND)))
-- \gen_clk|contador[13]~59\ = CARRY((!\gen_clk|contador[12]~57\) # (!\gen_clk|contador\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(13),
	datad => VCC,
	cin => \gen_clk|contador[12]~57\,
	combout => \gen_clk|contador[13]~58_combout\,
	cout => \gen_clk|contador[13]~59\);

-- Location: FF_X15_Y14_N27
\gen_clk|contador[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[13]~58_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(13));

-- Location: LCCOMB_X15_Y14_N28
\gen_clk|contador[14]~60\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[14]~60_combout\ = (\gen_clk|contador\(14) & (\gen_clk|contador[13]~59\ $ (GND))) # (!\gen_clk|contador\(14) & (!\gen_clk|contador[13]~59\ & VCC))
-- \gen_clk|contador[14]~61\ = CARRY((\gen_clk|contador\(14) & !\gen_clk|contador[13]~59\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(14),
	datad => VCC,
	cin => \gen_clk|contador[13]~59\,
	combout => \gen_clk|contador[14]~60_combout\,
	cout => \gen_clk|contador[14]~61\);

-- Location: FF_X15_Y14_N29
\gen_clk|contador[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[14]~60_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(14));

-- Location: LCCOMB_X15_Y14_N30
\gen_clk|contador[15]~62\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[15]~62_combout\ = (\gen_clk|contador\(15) & (!\gen_clk|contador[14]~61\)) # (!\gen_clk|contador\(15) & ((\gen_clk|contador[14]~61\) # (GND)))
-- \gen_clk|contador[15]~63\ = CARRY((!\gen_clk|contador[14]~61\) # (!\gen_clk|contador\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(15),
	datad => VCC,
	cin => \gen_clk|contador[14]~61\,
	combout => \gen_clk|contador[15]~62_combout\,
	cout => \gen_clk|contador[15]~63\);

-- Location: FF_X15_Y14_N31
\gen_clk|contador[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[15]~62_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(15));

-- Location: LCCOMB_X15_Y13_N0
\gen_clk|contador[16]~64\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[16]~64_combout\ = (\gen_clk|contador\(16) & (\gen_clk|contador[15]~63\ $ (GND))) # (!\gen_clk|contador\(16) & (!\gen_clk|contador[15]~63\ & VCC))
-- \gen_clk|contador[16]~65\ = CARRY((\gen_clk|contador\(16) & !\gen_clk|contador[15]~63\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(16),
	datad => VCC,
	cin => \gen_clk|contador[15]~63\,
	combout => \gen_clk|contador[16]~64_combout\,
	cout => \gen_clk|contador[16]~65\);

-- Location: FF_X15_Y13_N1
\gen_clk|contador[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[16]~64_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(16));

-- Location: LCCOMB_X15_Y13_N2
\gen_clk|contador[17]~66\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[17]~66_combout\ = (\gen_clk|contador\(17) & (!\gen_clk|contador[16]~65\)) # (!\gen_clk|contador\(17) & ((\gen_clk|contador[16]~65\) # (GND)))
-- \gen_clk|contador[17]~67\ = CARRY((!\gen_clk|contador[16]~65\) # (!\gen_clk|contador\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(17),
	datad => VCC,
	cin => \gen_clk|contador[16]~65\,
	combout => \gen_clk|contador[17]~66_combout\,
	cout => \gen_clk|contador[17]~67\);

-- Location: FF_X15_Y13_N3
\gen_clk|contador[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[17]~66_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(17));

-- Location: LCCOMB_X15_Y13_N4
\gen_clk|contador[18]~68\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[18]~68_combout\ = (\gen_clk|contador\(18) & (\gen_clk|contador[17]~67\ $ (GND))) # (!\gen_clk|contador\(18) & (!\gen_clk|contador[17]~67\ & VCC))
-- \gen_clk|contador[18]~69\ = CARRY((\gen_clk|contador\(18) & !\gen_clk|contador[17]~67\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(18),
	datad => VCC,
	cin => \gen_clk|contador[17]~67\,
	combout => \gen_clk|contador[18]~68_combout\,
	cout => \gen_clk|contador[18]~69\);

-- Location: FF_X15_Y13_N5
\gen_clk|contador[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[18]~68_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(18));

-- Location: LCCOMB_X15_Y13_N6
\gen_clk|contador[19]~70\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[19]~70_combout\ = (\gen_clk|contador\(19) & (!\gen_clk|contador[18]~69\)) # (!\gen_clk|contador\(19) & ((\gen_clk|contador[18]~69\) # (GND)))
-- \gen_clk|contador[19]~71\ = CARRY((!\gen_clk|contador[18]~69\) # (!\gen_clk|contador\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(19),
	datad => VCC,
	cin => \gen_clk|contador[18]~69\,
	combout => \gen_clk|contador[19]~70_combout\,
	cout => \gen_clk|contador[19]~71\);

-- Location: FF_X15_Y13_N7
\gen_clk|contador[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[19]~70_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(19));

-- Location: LCCOMB_X15_Y13_N8
\gen_clk|contador[20]~72\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[20]~72_combout\ = (\gen_clk|contador\(20) & (\gen_clk|contador[19]~71\ $ (GND))) # (!\gen_clk|contador\(20) & (!\gen_clk|contador[19]~71\ & VCC))
-- \gen_clk|contador[20]~73\ = CARRY((\gen_clk|contador\(20) & !\gen_clk|contador[19]~71\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(20),
	datad => VCC,
	cin => \gen_clk|contador[19]~71\,
	combout => \gen_clk|contador[20]~72_combout\,
	cout => \gen_clk|contador[20]~73\);

-- Location: FF_X15_Y13_N9
\gen_clk|contador[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[20]~72_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(20));

-- Location: LCCOMB_X15_Y13_N10
\gen_clk|contador[21]~74\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[21]~74_combout\ = (\gen_clk|contador\(21) & (!\gen_clk|contador[20]~73\)) # (!\gen_clk|contador\(21) & ((\gen_clk|contador[20]~73\) # (GND)))
-- \gen_clk|contador[21]~75\ = CARRY((!\gen_clk|contador[20]~73\) # (!\gen_clk|contador\(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(21),
	datad => VCC,
	cin => \gen_clk|contador[20]~73\,
	combout => \gen_clk|contador[21]~74_combout\,
	cout => \gen_clk|contador[21]~75\);

-- Location: FF_X15_Y13_N11
\gen_clk|contador[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[21]~74_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(21));

-- Location: LCCOMB_X15_Y13_N12
\gen_clk|contador[22]~76\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[22]~76_combout\ = (\gen_clk|contador\(22) & (\gen_clk|contador[21]~75\ $ (GND))) # (!\gen_clk|contador\(22) & (!\gen_clk|contador[21]~75\ & VCC))
-- \gen_clk|contador[22]~77\ = CARRY((\gen_clk|contador\(22) & !\gen_clk|contador[21]~75\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(22),
	datad => VCC,
	cin => \gen_clk|contador[21]~75\,
	combout => \gen_clk|contador[22]~76_combout\,
	cout => \gen_clk|contador[22]~77\);

-- Location: FF_X15_Y13_N13
\gen_clk|contador[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[22]~76_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(22));

-- Location: LCCOMB_X15_Y13_N14
\gen_clk|contador[23]~78\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[23]~78_combout\ = (\gen_clk|contador\(23) & (!\gen_clk|contador[22]~77\)) # (!\gen_clk|contador\(23) & ((\gen_clk|contador[22]~77\) # (GND)))
-- \gen_clk|contador[23]~79\ = CARRY((!\gen_clk|contador[22]~77\) # (!\gen_clk|contador\(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(23),
	datad => VCC,
	cin => \gen_clk|contador[22]~77\,
	combout => \gen_clk|contador[23]~78_combout\,
	cout => \gen_clk|contador[23]~79\);

-- Location: FF_X15_Y13_N15
\gen_clk|contador[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[23]~78_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(23));

-- Location: LCCOMB_X15_Y13_N16
\gen_clk|contador[24]~80\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[24]~80_combout\ = (\gen_clk|contador\(24) & (\gen_clk|contador[23]~79\ $ (GND))) # (!\gen_clk|contador\(24) & (!\gen_clk|contador[23]~79\ & VCC))
-- \gen_clk|contador[24]~81\ = CARRY((\gen_clk|contador\(24) & !\gen_clk|contador[23]~79\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(24),
	datad => VCC,
	cin => \gen_clk|contador[23]~79\,
	combout => \gen_clk|contador[24]~80_combout\,
	cout => \gen_clk|contador[24]~81\);

-- Location: FF_X15_Y13_N17
\gen_clk|contador[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[24]~80_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(24));

-- Location: LCCOMB_X15_Y13_N18
\gen_clk|contador[25]~82\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[25]~82_combout\ = (\gen_clk|contador\(25) & (!\gen_clk|contador[24]~81\)) # (!\gen_clk|contador\(25) & ((\gen_clk|contador[24]~81\) # (GND)))
-- \gen_clk|contador[25]~83\ = CARRY((!\gen_clk|contador[24]~81\) # (!\gen_clk|contador\(25)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(25),
	datad => VCC,
	cin => \gen_clk|contador[24]~81\,
	combout => \gen_clk|contador[25]~82_combout\,
	cout => \gen_clk|contador[25]~83\);

-- Location: FF_X15_Y13_N19
\gen_clk|contador[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[25]~82_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(25));

-- Location: LCCOMB_X15_Y13_N20
\gen_clk|contador[26]~84\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[26]~84_combout\ = (\gen_clk|contador\(26) & (\gen_clk|contador[25]~83\ $ (GND))) # (!\gen_clk|contador\(26) & (!\gen_clk|contador[25]~83\ & VCC))
-- \gen_clk|contador[26]~85\ = CARRY((\gen_clk|contador\(26) & !\gen_clk|contador[25]~83\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(26),
	datad => VCC,
	cin => \gen_clk|contador[25]~83\,
	combout => \gen_clk|contador[26]~84_combout\,
	cout => \gen_clk|contador[26]~85\);

-- Location: FF_X15_Y13_N21
\gen_clk|contador[26]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[26]~84_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(26));

-- Location: LCCOMB_X15_Y13_N22
\gen_clk|contador[27]~86\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[27]~86_combout\ = (\gen_clk|contador\(27) & (!\gen_clk|contador[26]~85\)) # (!\gen_clk|contador\(27) & ((\gen_clk|contador[26]~85\) # (GND)))
-- \gen_clk|contador[27]~87\ = CARRY((!\gen_clk|contador[26]~85\) # (!\gen_clk|contador\(27)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(27),
	datad => VCC,
	cin => \gen_clk|contador[26]~85\,
	combout => \gen_clk|contador[27]~86_combout\,
	cout => \gen_clk|contador[27]~87\);

-- Location: FF_X15_Y13_N23
\gen_clk|contador[27]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[27]~86_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(27));

-- Location: LCCOMB_X15_Y13_N24
\gen_clk|contador[28]~88\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[28]~88_combout\ = (\gen_clk|contador\(28) & (\gen_clk|contador[27]~87\ $ (GND))) # (!\gen_clk|contador\(28) & (!\gen_clk|contador[27]~87\ & VCC))
-- \gen_clk|contador[28]~89\ = CARRY((\gen_clk|contador\(28) & !\gen_clk|contador[27]~87\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(28),
	datad => VCC,
	cin => \gen_clk|contador[27]~87\,
	combout => \gen_clk|contador[28]~88_combout\,
	cout => \gen_clk|contador[28]~89\);

-- Location: FF_X15_Y13_N25
\gen_clk|contador[28]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[28]~88_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(28));

-- Location: LCCOMB_X15_Y13_N26
\gen_clk|contador[29]~90\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[29]~90_combout\ = (\gen_clk|contador\(29) & (!\gen_clk|contador[28]~89\)) # (!\gen_clk|contador\(29) & ((\gen_clk|contador[28]~89\) # (GND)))
-- \gen_clk|contador[29]~91\ = CARRY((!\gen_clk|contador[28]~89\) # (!\gen_clk|contador\(29)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(29),
	datad => VCC,
	cin => \gen_clk|contador[28]~89\,
	combout => \gen_clk|contador[29]~90_combout\,
	cout => \gen_clk|contador[29]~91\);

-- Location: FF_X15_Y13_N27
\gen_clk|contador[29]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[29]~90_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(29));

-- Location: LCCOMB_X15_Y13_N28
\gen_clk|contador[30]~92\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[30]~92_combout\ = (\gen_clk|contador\(30) & (\gen_clk|contador[29]~91\ $ (GND))) # (!\gen_clk|contador\(30) & (!\gen_clk|contador[29]~91\ & VCC))
-- \gen_clk|contador[30]~93\ = CARRY((\gen_clk|contador\(30) & !\gen_clk|contador[29]~91\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gen_clk|contador\(30),
	datad => VCC,
	cin => \gen_clk|contador[29]~91\,
	combout => \gen_clk|contador[30]~92_combout\,
	cout => \gen_clk|contador[30]~93\);

-- Location: FF_X15_Y13_N29
\gen_clk|contador[30]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[30]~92_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(30));

-- Location: LCCOMB_X15_Y13_N30
\gen_clk|contador[31]~94\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|contador[31]~94_combout\ = \gen_clk|contador\(31) $ (\gen_clk|contador[30]~93\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|contador\(31),
	cin => \gen_clk|contador[30]~93\,
	combout => \gen_clk|contador[31]~94_combout\);

-- Location: FF_X15_Y13_N31
\gen_clk|contador[31]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|contador[31]~94_combout\,
	sclr => \gen_clk|LessThan0~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|contador\(31));

-- Location: LCCOMB_X14_Y14_N2
\gen_clk|clk_aux~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|clk_aux~0_combout\ = \gen_clk|clk_aux~q\ $ (((!\gen_clk|contador\(31) & (!\gen_clk|LessThan0~1_combout\ & !\gen_clk|LessThan0~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gen_clk|clk_aux~q\,
	datab => \gen_clk|contador\(31),
	datac => \gen_clk|LessThan0~1_combout\,
	datad => \gen_clk|LessThan0~9_combout\,
	combout => \gen_clk|clk_aux~0_combout\);

-- Location: LCCOMB_X14_Y14_N12
\gen_clk|clk_aux~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \gen_clk|clk_aux~feeder_combout\ = \gen_clk|clk_aux~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \gen_clk|clk_aux~0_combout\,
	combout => \gen_clk|clk_aux~feeder_combout\);

-- Location: FF_X14_Y14_N13
\gen_clk|clk_aux\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_in~inputclkctrl_outclk\,
	d => \gen_clk|clk_aux~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gen_clk|clk_aux~q\);

-- Location: LCCOMB_X14_Y14_N0
\comb~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \comb~0_combout\ = LCELL((\run_count~q\ & \gen_clk|clk_aux~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \run_count~q\,
	datad => \gen_clk|clk_aux~q\,
	combout => \comb~0_combout\);

-- Location: CLKCTRL_G2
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

-- Location: LCCOMB_X31_Y28_N22
\bloque_contador|unidades_seg~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_contador|unidades_seg~1_combout\ = (!\bloque_contador|unidades_seg\(3) & (\bloque_contador|unidades_seg\(1) $ (\bloque_contador|unidades_seg\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_contador|unidades_seg\(3),
	datac => \bloque_contador|unidades_seg\(1),
	datad => \bloque_contador|unidades_seg\(0),
	combout => \bloque_contador|unidades_seg~1_combout\);

-- Location: FF_X31_Y28_N23
\bloque_contador|unidades_seg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_contador|unidades_seg~1_combout\,
	clrn => \reset_btn~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_contador|unidades_seg\(1));

-- Location: LCCOMB_X31_Y28_N2
\bloque_contador|unidades_seg~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_contador|unidades_seg~3_combout\ = (\bloque_contador|unidades_seg\(2) & (\bloque_contador|unidades_seg\(1) & (!\bloque_contador|unidades_seg\(3) & \bloque_contador|unidades_seg\(0)))) # (!\bloque_contador|unidades_seg\(2) & 
-- (!\bloque_contador|unidades_seg\(1) & (\bloque_contador|unidades_seg\(3) & !\bloque_contador|unidades_seg\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|unidades_seg\(2),
	datab => \bloque_contador|unidades_seg\(1),
	datac => \bloque_contador|unidades_seg\(3),
	datad => \bloque_contador|unidades_seg\(0),
	combout => \bloque_contador|unidades_seg~3_combout\);

-- Location: FF_X31_Y28_N3
\bloque_contador|unidades_seg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_contador|unidades_seg~3_combout\,
	clrn => \reset_btn~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_contador|unidades_seg\(3));

-- Location: LCCOMB_X31_Y28_N28
\bloque_contador|unidades_seg~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_contador|unidades_seg~0_combout\ = (!\bloque_contador|unidades_seg\(0) & (((!\bloque_contador|unidades_seg\(2) & !\bloque_contador|unidades_seg\(1))) # (!\bloque_contador|unidades_seg\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|unidades_seg\(2),
	datab => \bloque_contador|unidades_seg\(3),
	datac => \bloque_contador|unidades_seg\(0),
	datad => \bloque_contador|unidades_seg\(1),
	combout => \bloque_contador|unidades_seg~0_combout\);

-- Location: FF_X31_Y28_N29
\bloque_contador|unidades_seg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_contador|unidades_seg~0_combout\,
	clrn => \reset_btn~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_contador|unidades_seg\(0));

-- Location: LCCOMB_X31_Y28_N8
\bloque_contador|unidades_seg~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_contador|unidades_seg~2_combout\ = (!\bloque_contador|unidades_seg\(3) & (\bloque_contador|unidades_seg\(2) $ (((\bloque_contador|unidades_seg\(0) & \bloque_contador|unidades_seg\(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|unidades_seg\(0),
	datab => \bloque_contador|unidades_seg\(3),
	datac => \bloque_contador|unidades_seg\(2),
	datad => \bloque_contador|unidades_seg\(1),
	combout => \bloque_contador|unidades_seg~2_combout\);

-- Location: FF_X31_Y28_N9
\bloque_contador|unidades_seg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_contador|unidades_seg~2_combout\,
	clrn => \reset_btn~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_contador|unidades_seg\(2));

-- Location: LCCOMB_X23_Y28_N0
\display_u|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_u|Mux6~0_combout\ = (\bloque_contador|unidades_seg\(1) & (((\bloque_contador|unidades_seg\(3))))) # (!\bloque_contador|unidades_seg\(1) & (\bloque_contador|unidades_seg\(2) $ (((\bloque_contador|unidades_seg\(0) & 
-- !\bloque_contador|unidades_seg\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|unidades_seg\(2),
	datab => \bloque_contador|unidades_seg\(0),
	datac => \bloque_contador|unidades_seg\(3),
	datad => \bloque_contador|unidades_seg\(1),
	combout => \display_u|Mux6~0_combout\);

-- Location: LCCOMB_X23_Y28_N6
\display_u|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_u|Mux5~0_combout\ = (\bloque_contador|unidades_seg\(2) & ((\bloque_contador|unidades_seg\(3)) # (\bloque_contador|unidades_seg\(0) $ (\bloque_contador|unidades_seg\(1))))) # (!\bloque_contador|unidades_seg\(2) & 
-- (((\bloque_contador|unidades_seg\(3) & \bloque_contador|unidades_seg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|unidades_seg\(2),
	datab => \bloque_contador|unidades_seg\(0),
	datac => \bloque_contador|unidades_seg\(3),
	datad => \bloque_contador|unidades_seg\(1),
	combout => \display_u|Mux5~0_combout\);

-- Location: LCCOMB_X23_Y28_N12
\display_u|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_u|Mux4~0_combout\ = (\bloque_contador|unidades_seg\(2) & (((\bloque_contador|unidades_seg\(3))))) # (!\bloque_contador|unidades_seg\(2) & (\bloque_contador|unidades_seg\(1) & ((\bloque_contador|unidades_seg\(3)) # 
-- (!\bloque_contador|unidades_seg\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|unidades_seg\(2),
	datab => \bloque_contador|unidades_seg\(0),
	datac => \bloque_contador|unidades_seg\(3),
	datad => \bloque_contador|unidades_seg\(1),
	combout => \display_u|Mux4~0_combout\);

-- Location: LCCOMB_X23_Y28_N2
\display_u|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_u|Mux3~0_combout\ = (\bloque_contador|unidades_seg\(1) & ((\bloque_contador|unidades_seg\(3)) # ((\bloque_contador|unidades_seg\(2) & \bloque_contador|unidades_seg\(0))))) # (!\bloque_contador|unidades_seg\(1) & (\bloque_contador|unidades_seg\(2) 
-- $ (((\bloque_contador|unidades_seg\(0) & !\bloque_contador|unidades_seg\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100010100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|unidades_seg\(2),
	datab => \bloque_contador|unidades_seg\(0),
	datac => \bloque_contador|unidades_seg\(3),
	datad => \bloque_contador|unidades_seg\(1),
	combout => \display_u|Mux3~0_combout\);

-- Location: LCCOMB_X23_Y28_N8
\display_u|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_u|Mux2~0_combout\ = (\bloque_contador|unidades_seg\(0)) # ((\bloque_contador|unidades_seg\(1) & ((\bloque_contador|unidades_seg\(3)))) # (!\bloque_contador|unidades_seg\(1) & (\bloque_contador|unidades_seg\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|unidades_seg\(2),
	datab => \bloque_contador|unidades_seg\(0),
	datac => \bloque_contador|unidades_seg\(3),
	datad => \bloque_contador|unidades_seg\(1),
	combout => \display_u|Mux2~0_combout\);

-- Location: LCCOMB_X31_Y28_N24
\display_u|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_u|Mux1~0_combout\ = (\bloque_contador|unidades_seg\(0) & ((\bloque_contador|unidades_seg\(1)) # (\bloque_contador|unidades_seg\(3) $ (!\bloque_contador|unidades_seg\(2))))) # (!\bloque_contador|unidades_seg\(0) & 
-- ((\bloque_contador|unidades_seg\(2) & (\bloque_contador|unidades_seg\(3))) # (!\bloque_contador|unidades_seg\(2) & ((\bloque_contador|unidades_seg\(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|unidades_seg\(0),
	datab => \bloque_contador|unidades_seg\(3),
	datac => \bloque_contador|unidades_seg\(2),
	datad => \bloque_contador|unidades_seg\(1),
	combout => \display_u|Mux1~0_combout\);

-- Location: LCCOMB_X23_Y28_N14
\display_u|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_u|Mux0~0_combout\ = (\bloque_contador|unidades_seg\(2) & (!\bloque_contador|unidades_seg\(3) & ((!\bloque_contador|unidades_seg\(1)) # (!\bloque_contador|unidades_seg\(0))))) # (!\bloque_contador|unidades_seg\(2) & 
-- ((\bloque_contador|unidades_seg\(3) $ (\bloque_contador|unidades_seg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|unidades_seg\(2),
	datab => \bloque_contador|unidades_seg\(0),
	datac => \bloque_contador|unidades_seg\(3),
	datad => \bloque_contador|unidades_seg\(1),
	combout => \display_u|Mux0~0_combout\);

-- Location: LCCOMB_X31_Y28_N14
\bloque_contador|decenas_seg~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_contador|decenas_seg~2_combout\ = (!\bloque_contador|decenas_seg\(2) & (\bloque_contador|decenas_seg\(1) $ (\bloque_contador|decenas_seg\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|decenas_seg\(2),
	datac => \bloque_contador|decenas_seg\(1),
	datad => \bloque_contador|decenas_seg\(0),
	combout => \bloque_contador|decenas_seg~2_combout\);

-- Location: LCCOMB_X31_Y28_N20
\bloque_contador|LessThan0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_contador|LessThan0~0_combout\ = ((!\bloque_contador|unidades_seg\(1) & (!\bloque_contador|unidades_seg\(0) & !\bloque_contador|unidades_seg\(2)))) # (!\bloque_contador|unidades_seg\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|unidades_seg\(1),
	datab => \bloque_contador|unidades_seg\(0),
	datac => \bloque_contador|unidades_seg\(2),
	datad => \bloque_contador|unidades_seg\(3),
	combout => \bloque_contador|LessThan0~0_combout\);

-- Location: FF_X31_Y28_N15
\bloque_contador|decenas_seg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_contador|decenas_seg~2_combout\,
	clrn => \reset_btn~input_o\,
	ena => \bloque_contador|ALT_INV_LessThan0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_contador|decenas_seg\(1));

-- Location: LCCOMB_X31_Y28_N26
\bloque_contador|decenas_seg~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_contador|decenas_seg~0_combout\ = (\bloque_contador|decenas_seg\(1) & (!\bloque_contador|decenas_seg\(2) & \bloque_contador|decenas_seg\(0))) # (!\bloque_contador|decenas_seg\(1) & (\bloque_contador|decenas_seg\(2) & 
-- !\bloque_contador|decenas_seg\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_contador|decenas_seg\(1),
	datac => \bloque_contador|decenas_seg\(2),
	datad => \bloque_contador|decenas_seg\(0),
	combout => \bloque_contador|decenas_seg~0_combout\);

-- Location: FF_X31_Y28_N27
\bloque_contador|decenas_seg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_contador|decenas_seg~0_combout\,
	clrn => \reset_btn~input_o\,
	ena => \bloque_contador|ALT_INV_LessThan0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_contador|decenas_seg\(2));

-- Location: LCCOMB_X31_Y28_N12
\bloque_contador|decenas_seg~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_contador|decenas_seg~1_combout\ = (!\bloque_contador|decenas_seg\(0) & ((!\bloque_contador|decenas_seg\(1)) # (!\bloque_contador|decenas_seg\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011100000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|decenas_seg\(2),
	datab => \bloque_contador|decenas_seg\(1),
	datac => \bloque_contador|decenas_seg\(0),
	combout => \bloque_contador|decenas_seg~1_combout\);

-- Location: FF_X31_Y28_N13
\bloque_contador|decenas_seg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_contador|decenas_seg~1_combout\,
	clrn => \reset_btn~input_o\,
	ena => \bloque_contador|ALT_INV_LessThan0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_contador|decenas_seg\(0));

-- Location: LCCOMB_X31_Y28_N4
\display_d|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_d|Mux6~0_combout\ = (!\bloque_contador|decenas_seg\(1) & (\bloque_contador|decenas_seg\(0) $ (\bloque_contador|decenas_seg\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|decenas_seg\(0),
	datab => \bloque_contador|decenas_seg\(1),
	datac => \bloque_contador|decenas_seg\(2),
	combout => \display_d|Mux6~0_combout\);

-- Location: LCCOMB_X30_Y28_N0
\display_d|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_d|Mux5~0_combout\ = (\bloque_contador|decenas_seg\(2) & (\bloque_contador|decenas_seg\(1) $ (\bloque_contador|decenas_seg\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_contador|decenas_seg\(1),
	datac => \bloque_contador|decenas_seg\(0),
	datad => \bloque_contador|decenas_seg\(2),
	combout => \display_d|Mux5~0_combout\);

-- Location: LCCOMB_X30_Y28_N2
\display_d|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_d|Mux4~0_combout\ = (\bloque_contador|decenas_seg\(1) & (!\bloque_contador|decenas_seg\(0) & !\bloque_contador|decenas_seg\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_contador|decenas_seg\(1),
	datac => \bloque_contador|decenas_seg\(0),
	datad => \bloque_contador|decenas_seg\(2),
	combout => \display_d|Mux4~0_combout\);

-- Location: LCCOMB_X31_Y28_N10
\display_d|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_d|Mux3~0_combout\ = (\bloque_contador|decenas_seg\(0) & (\bloque_contador|decenas_seg\(1) $ (!\bloque_contador|decenas_seg\(2)))) # (!\bloque_contador|decenas_seg\(0) & (!\bloque_contador|decenas_seg\(1) & \bloque_contador|decenas_seg\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001010010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|decenas_seg\(0),
	datab => \bloque_contador|decenas_seg\(1),
	datac => \bloque_contador|decenas_seg\(2),
	combout => \display_d|Mux3~0_combout\);

-- Location: LCCOMB_X31_Y28_N16
\display_d|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_d|Mux2~0_combout\ = (\bloque_contador|decenas_seg\(0)) # ((!\bloque_contador|decenas_seg\(1) & \bloque_contador|decenas_seg\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|decenas_seg\(0),
	datab => \bloque_contador|decenas_seg\(1),
	datac => \bloque_contador|decenas_seg\(2),
	combout => \display_d|Mux2~0_combout\);

-- Location: LCCOMB_X30_Y28_N4
\display_d|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_d|Mux1~0_combout\ = (\bloque_contador|decenas_seg\(1) & ((\bloque_contador|decenas_seg\(0)) # (!\bloque_contador|decenas_seg\(2)))) # (!\bloque_contador|decenas_seg\(1) & (\bloque_contador|decenas_seg\(0) & !\bloque_contador|decenas_seg\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bloque_contador|decenas_seg\(1),
	datac => \bloque_contador|decenas_seg\(0),
	datad => \bloque_contador|decenas_seg\(2),
	combout => \display_d|Mux1~0_combout\);

-- Location: LCCOMB_X31_Y28_N18
\display_d|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_d|Mux0~0_combout\ = (\bloque_contador|decenas_seg\(1) & (\bloque_contador|decenas_seg\(0) & \bloque_contador|decenas_seg\(2))) # (!\bloque_contador|decenas_seg\(1) & ((!\bloque_contador|decenas_seg\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001110000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|decenas_seg\(0),
	datab => \bloque_contador|decenas_seg\(1),
	datac => \bloque_contador|decenas_seg\(2),
	combout => \display_d|Mux0~0_combout\);

-- Location: LCCOMB_X32_Y28_N24
\bloque_contador|minutos_cnt~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_contador|minutos_cnt~3_combout\ = (!\bloque_contador|minutos_cnt\(3) & (\bloque_contador|minutos_cnt\(2) $ (((\bloque_contador|minutos_cnt\(0) & \bloque_contador|minutos_cnt\(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|minutos_cnt\(0),
	datab => \bloque_contador|minutos_cnt\(3),
	datac => \bloque_contador|minutos_cnt\(2),
	datad => \bloque_contador|minutos_cnt\(1),
	combout => \bloque_contador|minutos_cnt~3_combout\);

-- Location: LCCOMB_X31_Y28_N6
\bloque_contador|minutos_cnt[3]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_contador|minutos_cnt[3]~1_combout\ = (\bloque_contador|decenas_seg\(2) & (!\bloque_contador|LessThan0~0_combout\ & ((\bloque_contador|decenas_seg\(0)) # (\bloque_contador|decenas_seg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|decenas_seg\(0),
	datab => \bloque_contador|decenas_seg\(1),
	datac => \bloque_contador|decenas_seg\(2),
	datad => \bloque_contador|LessThan0~0_combout\,
	combout => \bloque_contador|minutos_cnt[3]~1_combout\);

-- Location: FF_X32_Y28_N25
\bloque_contador|minutos_cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_contador|minutos_cnt~3_combout\,
	clrn => \reset_btn~input_o\,
	ena => \bloque_contador|minutos_cnt[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_contador|minutos_cnt\(2));

-- Location: LCCOMB_X32_Y28_N18
\bloque_contador|minutos_cnt~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_contador|minutos_cnt~4_combout\ = (\bloque_contador|minutos_cnt\(1) & (\bloque_contador|minutos_cnt\(2) & (!\bloque_contador|minutos_cnt\(3) & \bloque_contador|minutos_cnt\(0)))) # (!\bloque_contador|minutos_cnt\(1) & 
-- (!\bloque_contador|minutos_cnt\(2) & (\bloque_contador|minutos_cnt\(3) & !\bloque_contador|minutos_cnt\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|minutos_cnt\(1),
	datab => \bloque_contador|minutos_cnt\(2),
	datac => \bloque_contador|minutos_cnt\(3),
	datad => \bloque_contador|minutos_cnt\(0),
	combout => \bloque_contador|minutos_cnt~4_combout\);

-- Location: FF_X32_Y28_N19
\bloque_contador|minutos_cnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_contador|minutos_cnt~4_combout\,
	clrn => \reset_btn~input_o\,
	ena => \bloque_contador|minutos_cnt[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_contador|minutos_cnt\(3));

-- Location: LCCOMB_X32_Y28_N12
\bloque_contador|minutos_cnt~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_contador|minutos_cnt~0_combout\ = (!\bloque_contador|minutos_cnt\(0) & (((!\bloque_contador|minutos_cnt\(1) & !\bloque_contador|minutos_cnt\(2))) # (!\bloque_contador|minutos_cnt\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|minutos_cnt\(1),
	datab => \bloque_contador|minutos_cnt\(3),
	datac => \bloque_contador|minutos_cnt\(0),
	datad => \bloque_contador|minutos_cnt\(2),
	combout => \bloque_contador|minutos_cnt~0_combout\);

-- Location: FF_X32_Y28_N13
\bloque_contador|minutos_cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_contador|minutos_cnt~0_combout\,
	clrn => \reset_btn~input_o\,
	ena => \bloque_contador|minutos_cnt[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_contador|minutos_cnt\(0));

-- Location: LCCOMB_X32_Y28_N6
\bloque_contador|minutos_cnt~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \bloque_contador|minutos_cnt~2_combout\ = (!\bloque_contador|minutos_cnt\(3) & (\bloque_contador|minutos_cnt\(0) $ (\bloque_contador|minutos_cnt\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|minutos_cnt\(0),
	datac => \bloque_contador|minutos_cnt\(1),
	datad => \bloque_contador|minutos_cnt\(3),
	combout => \bloque_contador|minutos_cnt~2_combout\);

-- Location: FF_X32_Y28_N7
\bloque_contador|minutos_cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \comb~0clkctrl_outclk\,
	d => \bloque_contador|minutos_cnt~2_combout\,
	clrn => \reset_btn~input_o\,
	ena => \bloque_contador|minutos_cnt[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \bloque_contador|minutos_cnt\(1));

-- Location: LCCOMB_X32_Y28_N0
\display_m|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_m|Mux6~0_combout\ = (\bloque_contador|minutos_cnt\(1) & (((\bloque_contador|minutos_cnt\(3))))) # (!\bloque_contador|minutos_cnt\(1) & (\bloque_contador|minutos_cnt\(2) $ (((\bloque_contador|minutos_cnt\(0) & 
-- !\bloque_contador|minutos_cnt\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|minutos_cnt\(1),
	datab => \bloque_contador|minutos_cnt\(2),
	datac => \bloque_contador|minutos_cnt\(0),
	datad => \bloque_contador|minutos_cnt\(3),
	combout => \display_m|Mux6~0_combout\);

-- Location: LCCOMB_X32_Y28_N10
\display_m|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_m|Mux5~0_combout\ = (\bloque_contador|minutos_cnt\(2) & ((\bloque_contador|minutos_cnt\(3)) # (\bloque_contador|minutos_cnt\(1) $ (\bloque_contador|minutos_cnt\(0))))) # (!\bloque_contador|minutos_cnt\(2) & (\bloque_contador|minutos_cnt\(1) & 
-- ((\bloque_contador|minutos_cnt\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|minutos_cnt\(1),
	datab => \bloque_contador|minutos_cnt\(2),
	datac => \bloque_contador|minutos_cnt\(0),
	datad => \bloque_contador|minutos_cnt\(3),
	combout => \display_m|Mux5~0_combout\);

-- Location: LCCOMB_X32_Y28_N16
\display_m|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_m|Mux4~0_combout\ = (\bloque_contador|minutos_cnt\(2) & (((\bloque_contador|minutos_cnt\(3))))) # (!\bloque_contador|minutos_cnt\(2) & (\bloque_contador|minutos_cnt\(1) & ((\bloque_contador|minutos_cnt\(3)) # 
-- (!\bloque_contador|minutos_cnt\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|minutos_cnt\(1),
	datab => \bloque_contador|minutos_cnt\(2),
	datac => \bloque_contador|minutos_cnt\(0),
	datad => \bloque_contador|minutos_cnt\(3),
	combout => \display_m|Mux4~0_combout\);

-- Location: LCCOMB_X32_Y28_N2
\display_m|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_m|Mux3~0_combout\ = (\bloque_contador|minutos_cnt\(1) & ((\bloque_contador|minutos_cnt\(3)) # ((\bloque_contador|minutos_cnt\(2) & \bloque_contador|minutos_cnt\(0))))) # (!\bloque_contador|minutos_cnt\(1) & (\bloque_contador|minutos_cnt\(2) $ 
-- (((\bloque_contador|minutos_cnt\(0) & !\bloque_contador|minutos_cnt\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111010010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|minutos_cnt\(1),
	datab => \bloque_contador|minutos_cnt\(2),
	datac => \bloque_contador|minutos_cnt\(0),
	datad => \bloque_contador|minutos_cnt\(3),
	combout => \display_m|Mux3~0_combout\);

-- Location: LCCOMB_X32_Y28_N8
\display_m|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_m|Mux2~0_combout\ = (\bloque_contador|minutos_cnt\(0)) # ((\bloque_contador|minutos_cnt\(1) & ((\bloque_contador|minutos_cnt\(3)))) # (!\bloque_contador|minutos_cnt\(1) & (\bloque_contador|minutos_cnt\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|minutos_cnt\(1),
	datab => \bloque_contador|minutos_cnt\(2),
	datac => \bloque_contador|minutos_cnt\(0),
	datad => \bloque_contador|minutos_cnt\(3),
	combout => \display_m|Mux2~0_combout\);

-- Location: LCCOMB_X32_Y28_N26
\display_m|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_m|Mux1~0_combout\ = (\bloque_contador|minutos_cnt\(2) & ((\bloque_contador|minutos_cnt\(3)) # ((\bloque_contador|minutos_cnt\(1) & \bloque_contador|minutos_cnt\(0))))) # (!\bloque_contador|minutos_cnt\(2) & ((\bloque_contador|minutos_cnt\(1)) # 
-- ((\bloque_contador|minutos_cnt\(0) & !\bloque_contador|minutos_cnt\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111010110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|minutos_cnt\(1),
	datab => \bloque_contador|minutos_cnt\(2),
	datac => \bloque_contador|minutos_cnt\(0),
	datad => \bloque_contador|minutos_cnt\(3),
	combout => \display_m|Mux1~0_combout\);

-- Location: LCCOMB_X32_Y28_N20
\display_m|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \display_m|Mux0~0_combout\ = (\bloque_contador|minutos_cnt\(1) & (!\bloque_contador|minutos_cnt\(3) & ((!\bloque_contador|minutos_cnt\(0)) # (!\bloque_contador|minutos_cnt\(2))))) # (!\bloque_contador|minutos_cnt\(1) & (\bloque_contador|minutos_cnt\(2) $ 
-- (((\bloque_contador|minutos_cnt\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000101101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bloque_contador|minutos_cnt\(1),
	datab => \bloque_contador|minutos_cnt\(2),
	datac => \bloque_contador|minutos_cnt\(0),
	datad => \bloque_contador|minutos_cnt\(3),
	combout => \display_m|Mux0~0_combout\);

ww_disp_uni(0) <= \disp_uni[0]~output_o\;

ww_disp_uni(1) <= \disp_uni[1]~output_o\;

ww_disp_uni(2) <= \disp_uni[2]~output_o\;

ww_disp_uni(3) <= \disp_uni[3]~output_o\;

ww_disp_uni(4) <= \disp_uni[4]~output_o\;

ww_disp_uni(5) <= \disp_uni[5]~output_o\;

ww_disp_uni(6) <= \disp_uni[6]~output_o\;

ww_disp_dec(0) <= \disp_dec[0]~output_o\;

ww_disp_dec(1) <= \disp_dec[1]~output_o\;

ww_disp_dec(2) <= \disp_dec[2]~output_o\;

ww_disp_dec(3) <= \disp_dec[3]~output_o\;

ww_disp_dec(4) <= \disp_dec[4]~output_o\;

ww_disp_dec(5) <= \disp_dec[5]~output_o\;

ww_disp_dec(6) <= \disp_dec[6]~output_o\;

ww_disp_min(0) <= \disp_min[0]~output_o\;

ww_disp_min(1) <= \disp_min[1]~output_o\;

ww_disp_min(2) <= \disp_min[2]~output_o\;

ww_disp_min(3) <= \disp_min[3]~output_o\;

ww_disp_min(4) <= \disp_min[4]~output_o\;

ww_disp_min(5) <= \disp_min[5]~output_o\;

ww_disp_min(6) <= \disp_min[6]~output_o\;

ww_disp_min(7) <= \disp_min[7]~output_o\;
END structure;


