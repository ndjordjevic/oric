# Chapter 1: build a circuit and send it to the Tang Nano 20K.
#   make blink3        build the 3-blinks-a-second LED
#   make blink         build the 1 Hz blink, moved to LED 5 (pin 20)
#   make speeds        build the two-speed blink (hold button S1 = fast)
#   make flash-blink3 / flash-blink / flash-speeds    send it to the board
BUILD  ?= build
DEVICE  = GW2AR-LV18QN88C8/I7
FAMILY  = GW2A-18C
FREQ    = 27

blink blink3 speeds: %: $(BUILD)/%.fs

$(BUILD)/%.json: %.v
	mkdir -p $(BUILD)
	yosys -q -p "read_verilog $<; synth_gowin -top top -json $@"

$(BUILD)/%_pnr.json: $(BUILD)/%.json %.cst
	nextpnr-himbaechel --json $< --write $@ --device $(DEVICE) \
		--vopt family=$(FAMILY) --vopt cst=$*.cst --freq $(FREQ)

$(BUILD)/%.fs: $(BUILD)/%_pnr.json
	gowin_pack -d $(FAMILY) -o $@ $<

flash-%: $(BUILD)/%.fs
	openFPGALoader -b tangnano20k $<

# The same, into the board's permanent memory: the circuit will still be
# there when the board is unplugged and plugged in again.
keep-%: $(BUILD)/%.fs
	openFPGALoader -b tangnano20k -f $<

clean:
	rm -rf $(BUILD)

.PHONY: blink blink3 speeds clean
.PRECIOUS: $(BUILD)/%.json $(BUILD)/%_pnr.json
