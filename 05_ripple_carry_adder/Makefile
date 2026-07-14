TOP = ripple_carry_adder

all:
	iverilog -o sim.out rtl/full_adder.v rtl/ripple_carry_adder.v sim/ripple_carry_adder_tb.v

run:
	vvp sim.out

waves:
	gtkwave wave.vcd

clean:
	rm -f sim.out wave.vcd