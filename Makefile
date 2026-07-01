# Makefile

# defaults
SIM ?= icarus
TOPLEVEL_LANG ?= verilog

VERILOG_SOURCES += $(PWD)/32-bit-adder.sv
VERILOG_SOURCES += $(PWD)/ks-adder-16.sv
VERILOG_SOURCES += $(PWD)/alu_main.sv
# use VHDL_SOURCES for VHDL files

# COCOTB_TOPLEVEL is the name of the toplevel module in your Verilog or VHDL file
COCOTB_TOPLEVEL = alu_main

# COCOTB_TEST_MODULES is the basename of the Python test file(s)
COCOTB_TEST_MODULES = alu_main_test

COMPILE_ARGS += -g2012

export PYTHONPATH := $(PWD)
export LIBPYTHON_LOC=/c/Program Files/Python311/python311.dll


# include cocotb's make rules to take care of the simulator setup
include $(shell cocotb-config --makefiles)/Makefile.sim