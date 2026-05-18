VERILATOR = verilator
COV_TOOL = verilator_coverage
TOP_MODULE = top

SV_SOURCES = ../rtl/data_comparator.sv ../tb/top.sv
CPP_SOURCES = ../tb/comparator_model.cpp

UVM_HOME = ../1800.2-2017-1.0/src
UVM_PKG = $(UVM_HOME)/uvm_pkg.sv

UVM_TESTNAME ?= base_test
TEST_LIST ?= base_test

OBJ_DIR = obj_dir
LOG_DIR = logs
CMP_LOG = $(LOG_DIR)/verilator_compile.log
COV_DIR = $(LOG_DIR)/coverage

VERILATOR_FLAGS = --main --binary --build --cc --Mdir $(OBJ_DIR) --error-limit 5 --hierarchical --coverage -j 4 -Wall --timescale 1ns/1ns --top-module $(TOP_MODULE)

DISABLED_WARNINGS = -Wno-DECLFILENAME -Wno-CONSTRAINTIGN -Wno-MISINDENT -Wno-VARHIDDEN -Wno-WIDTHTRUNC -Wno-CASTCONST -Wno-WIDTHEXPAND -Wno-UNDRIVEN -Wno-UNUSEDSIGNAL -Wno-UNUSEDPARAM -Wno-SYMRSVDWORD -Wno-ZERODLY -Wno-CASEINCOMPLETE -Wno-SIDEEFFECT -Wno-fatal -Wno-REALCVT -Wno-EOFNEWLINE -Wno-IMPORTSTAR

INCDIRS = +incdir+"$(UVM_HOME)" +incdir+../rtl +incdir+../tb
DEFINES = +define+UVM_REPORT_DISABLE_FILE_LINE +define+UVM_NO_DPI +define+SVA_ON

.PHONY: build run_test run_regression cov_report clean

build: clean
	@echo "Compiling and building..."
	@mkdir -p $(LOG_DIR)
	$(VERILATOR) $(VERILATOR_FLAGS) $(DISABLED_WARNINGS) $(DEFINES) $(INCDIRS) $(UVM_PKG) $(SV_SOURCES) $(CPP_SOURCES) 2>&1 | tee $(CMP_LOG)

run_test: build
	@echo "Running test: $(UVM_TESTNAME)..."
	@mkdir -p $(COV_DIR)
	./$(OBJ_DIR)/V$(TOP_MODULE) +UVM_TESTNAME="$(UVM_TESTNAME)" +verilator+coverage+file+$(COV_DIR)/$(UVM_TESTNAME).cov 2>&1 | tee $(LOG_DIR)/$(UVM_TESTNAME).log
	@$(MAKE) cov_report

run_regression: build
	@echo "Running regression suite..."
	@mkdir -p $(COV_DIR)
	@for testname in $(TEST_LIST); do \
		echo "Running $$testname..."; \
		./$(OBJ_DIR)/V$(TOP_MODULE) +UVM_TESTNAME="$$testname" +verilator+coverage+file+$(COV_DIR)/$$testname.cov 2>&1 | tee $(LOG_DIR)/$$testname.log; \
	done
	@$(MAKE) cov_report

cov_report:
	@echo "Generating coverage report..."
	@$(COV_TOOL) --annotate $(LOG_DIR)/annotated_src $(COV_DIR)/*.cov > /dev/null 2>&1
	@$(COV_TOOL) --rank $(COV_DIR)/*.cov > $(LOG_DIR)/coverage_ranking.txt 2>&1
	@$(COV_TOOL) --write-info $(COV_DIR)/coverage.info $(COV_DIR)/*.cov > /dev/null 2>&1
	@lcov --extract $(COV_DIR)/coverage.info '*/data_comparator.sv' --output-file $(COV_DIR)/filtered.info > /dev/null 2>&1
	@genhtml $(COV_DIR)/filtered.info --output-directory $(LOG_DIR)/html_report > /dev/null 2>&1
	@echo "Report saved to $(LOG_DIR)/html_report/index.html"

clean:
	@echo "Cleaning generated files..."
	rm -rf $(OBJ_DIR) $(LOG_DIR)
