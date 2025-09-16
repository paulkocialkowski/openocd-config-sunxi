SUNXI_TOOLS_PATH = /home/paulk/projects/code/development/plastic/output/sunxi-tools
SUNXI_FEL = $(SUNXI_TOOLS_PATH)/sunxi-fel

#JTAG_LOOP = $(SUNXI_TOOLS_PATH)/jtag-loop.sunxi
JTAG_LOOP = $(SUNXI_TOOLS_PATH)/jtag-loop.sunxi
HELLO_WORLD = $(SUNXI_TOOLS_PATH)/uart0-helloworld-sdboot.sunxi

OPENOCD_CONFIG_ADAPTER = ft232h-module-jtag.cfg
#OPENOCD_CONFIG_CHIP = sun9iw1.a15.cfg
#OPENOCD_CONFIG_CHIP = sun8iw6.cfg
#OPENOCD_CONFIG_CHIP = sun9iw1.a7.cfg
#OPENOCD_CONFIG_CHIP = sun50iw9.cfg
OPENOCD_CONFIG_CHIP = sun50iw10.cfg
#OPENOCD_CONFIG_CHIP = sun55iw3.cfg

GDB = aarch64-linux-gnu-gdb

openocd:
	@openocd -f $(OPENOCD_CONFIG_ADAPTER) -f $(OPENOCD_CONFIG_CHIP)

.PHONY: openocd

openocd-telnet:
	@telnet localhost 4444

.PHONY: openocd-telnet

gdb:
	$(GDB) -ex "target extended-remote localhost:3333"
.PHONY: gdb

fel-devices:
	@$(SUNXI_FEL) -l

.PHONY: fel-devices

fel-hello-world:
	@$(SUNXI_FEL) uboot $(HELLO_WORLD)

.PHONY: fel-hello-world

fel-jtag-loop:
	@$(SUNXI_FEL) uboot $(JTAG_LOOP)

.PHONY: fel-jtag-loop
