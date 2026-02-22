CC = iverilog
FILES = src/adder8.v src/adder8_tb.v
BUILD_DIR = build
WAVE = gtkwave

$(BUILD_DIR)/a.out: $(FILES)
	mkdir $(BUILD_DIR)
	$(CC) -o $@ $^

all: $(BUILD_DIR)/a.out

clean:
	rm -rf $(BUILD_DIR)

run: all
	vvp $(BUILD_DIR)/a.out
	gtkwave $(BUILD_DIR)/wave.vcd

.PHONY: all clean run
.DEFAULT_GOAL := all