create_clock -period 8.000 -name clk -waveform {0.000 4.000} -add
create_clock -period 100.000 -name clk_1 -waveform {0.000 50.000} [get_ports clk]
