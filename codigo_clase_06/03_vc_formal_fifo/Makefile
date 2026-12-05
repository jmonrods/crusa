SHELL := /bin/bash
.ONESHELL:

PROJECT_ROOT := $(abspath $(CURDIR))

vcf_alu:
	source $(PROJECT_ROOT)/setup.sh
	mkdir -p work
	vcf -verdi -f vc_formal_fifo.tcl

clean:
	rm -rf work
	rm -rf vcst_rtdb
	rm -rf vcst_rtdb.bak
	rm -f novas.conf
	rm -f novas.rc
	rm -f vcst_command.log
	rm -f vcst_session.log
	rm -f vcst_session.log.bak
	rm -f .vcstPref
	rm -f vcf.log
	rm -f vcf.log.bak
	rm -f hector_command.log
	rm -rf .simon.out
	rm -rf verdiLog
	rm -rf *_learn_dir
	rm -rf .certitudeGUI