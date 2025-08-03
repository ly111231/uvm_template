#============================================================
#  Directory tree (project root)
#  ├─ cfg/
#  │   └─ filelist.f   	<- file list & configs
#  ├─ rtl/             	<- DUT sources
#  ├─ env/             	<- UVM environment
#  ├─ seq/             	<- UVM sequences
#  ├─ tc/              	<- UVM testcases (incl. base_test)
#  └─ sim/             	<- simulation artifacts
#      ├─ Makefile     	<- you are here (run make inside sim/)
#      ├─ build/       	<- compiled simv & compile logs
#      ├─ logs/        	<- per‑run outputs & run logs
#      ├─ cov/         	<- coverage database
#      └─ report/      	<- urg merge vdb & report
#============================================================
tc 		?= base_test
seed	?= 666
# ---------- Config ----------
FILELIST  ?= $(abspath ../cfg/filelist.f)
BUILD_DIR ?= build
OUT_DIR   ?= logs
COV_DIR   ?= cov
REPORT_DIR?= report
TC        ?= $(tc)
SEED      ?= $(seed)
COVERAGE  ?= 1
TC_DIR    ?= ../tc

# ---------- others ----------
SIMV 	 	:= $(abspath $(BUILD_DIR))/simv 
COV_ROOT 	:= $(abspath $(COV_DIR))
VERDI_LOG	:= $(OUT_DIR)/verdi

# ---------- Compile‑time options (vcs) ----------
VCS_OPTS :=
VCS_OPTS += -full64 -sverilog +v2k \
			-ntb_opts uvm-1.1 \
			-timescale=1ns/1ps \
			-debug_access+all -lca 

ifeq ($(COVERAGE),1)
	VCS_OPTS += -cm line+cond+fsm+tgl+branch \
				-cm_dir $(COV_ROOT)/base
endif
# ---------- Run‑time options (simv) ----------
VCS_RUN_OPTS :=
VCS_RUN_OPTS += +UVM_TESTNAME=$(TC) \
				+ntb_random_seed=$(SEED) \
				-l $(TC)_$(SEED).log

ifeq ($(COVERAGE),1)
	VCS_RUN_OPTS += -cm_dir $(COV_ROOT)/$(TC)_$(SEED) \
					-cm_name $(TC)_$(SEED)
endif

# ---------- Targets ----------
.PHONY: all comp run regression verdi list merge clean help

all: help

# 1) compile only
comp:
	@echo "[MAKE] Compiling (filelist: $(FILELIST)) ..."
	@mkdir -p $(BUILD_DIR) $(COV_DIR)
	@cd $(BUILD_DIR) && \
	vcs $(VCS_OPTS) -f $(FILELIST) -o simv -l compile.log
	@echo "[MAKE] Compile done (log: $(BUILD_DIR)/compile.log)"

# 2) run simulation
vcsrun: $(SIMV)
	@mkdir -p $(OUT_DIR)/$(TC)_$(SEED)
	@echo "[MAKE] Running $(TC) seed=$(SEED) ..."
	@echo "[MAKE] Exec  : $(SIMV) $(VCS_RUN_OPTS)"
	@cd $(OUT_DIR)/$(TC)_$(SEED) && \
	$(SIMV) $(VCS_RUN_OPTS)
	@echo "[MAKE] Run done (log: $(OUT_DIR)/$(TC)_$(SEED)/$(TC)_$(SEED).log)"

# 3) compile and run simulation
run:
	@make comp
	@make vcsrun

# 4) open Verdi for interactive debug
verdi: $(FILELIST)
	@echo "[MAKE] Launching Verdi ..."
	@mkdir -p $(VERDI_LOG)
	@cd $(VERDI_LOG) && \
	verdi -sv -f $(FILELIST) \
		-cov \
		&

# 5) merge coverage & generate report
merge:
	@echo "[MAKE] URG merging coverage in $(COV_DIR) ..."
	@rm -rf $(REPORT_DIR)
	@mkdir -p $(REPORT_DIR)
	@cd $(REPORT_DIR) && \
	urg -full64 \
		-dir $(COV_ROOT)/*.vdb \
		-dbname merged \
		-report urgReport \
		-log merge.log \
		-format both
	@echo "[MAKE] URG report generated under $(REPORT_DIR)/merged"

# 6) list all class names found in tc/*.sv (no filter)
list:
	@echo "Classes under $(TC_DIR):" && \
	grep -R --include='*.sv' -h "^[[:space:]]*class[[:space:]]\+" $(TC_DIR) | \
		sed -E 's/.*class[[:space:]]+([A-Za-z_][A-Za-z0-9_]*).*/\1/' | \
		sort -u

# 7) clean up
clean:
	rm -rf $(BUILD_DIR) $(OUT_DIR) $(COV_DIR) $(REPORT_DIR)
	@echo "[MAKE] Clean done."

# 8) help
help:
	@echo "================ Make Targets ==============="
	@echo "comp                	: compile only (using $(FILELIST))"
	@echo "run [tc=] [seed=]   	: run simulation"
	@echo "comp and run			: run multiple cases"
	@echo "verdi               	: open Verdi GUI after compile"
	@echo "merge           		: merge coverage with URG"
	@echo "list          		: list all class names in $(TC_DIR)"
	@echo "clean               	: remove build/output/coverage dirs"
	@echo "Vars  : FILELIST OUT_DIR BUILD_DIR COV_DIR COVERAGE etc."
	@echo "============================================"
