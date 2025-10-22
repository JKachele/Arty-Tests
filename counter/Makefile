######################################################################
# @author      : Justin Kachele (justin@kachele.com)
# @file        : Makefile
# @created     : Monday Oct 20, 2025 15:38:12 EDT
######################################################################

.phony: all build upload store clean 

all:
	cd tcl; \
	vivado -mode tcl -source build.tcl; \
	vivado -mode tcl -source upload.tcl; \
	cd ..

build:
	cd tcl; \
	vivado -mode tcl -source build.tcl; \
	cd ..

upload:
	cd tcl; \
	vivado -mode tcl -source upload.tcl; \
	cd ..

store: 
	cd tcl; \
	vivado -mode tcl -source store.tcl; \
	cd ..

clean:
	rm *.bit *.bin vivado*

