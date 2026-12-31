# 50 RTL Design Challenges — non-destructive project runner
# Usage: make test PROJECT=13   (also accepts PROJECT=1 or PROJECT=01)
# Existing RTL, testbenches, and committed VCD/GTKW files are never modified.

SHELL := /bin/bash
.DEFAULT_GOAL := help

IVERILOG ?= iverilog
VVP ?= vvp
VERILATOR ?= verilator
SURFER ?= surfer

PROJECT ?=
PROJECT_ID := $(shell printf '%s' '$(PROJECT)' | sed -E 's/^0+//; s/^([0-9])$$/0\1/')
PROJECT_DIR := $(firstword $(wildcard 50_RTL_Designs/$(PROJECT_ID)_*))
BUILD_DIR := .build/$(PROJECT_ID)
RTL_FILES := $(filter-out $(wildcard $(PROJECT_DIR)/tb_*.v $(PROJECT_DIR)/tb_*.sv $(PROJECT_DIR)/*_tb.v $(PROJECT_DIR)/*_tb.sv),$(wildcard $(PROJECT_DIR)/*.v $(PROJECT_DIR)/*.sv))
TB_FILES := $(wildcard $(PROJECT_DIR)/tb_*.v $(PROJECT_DIR)/tb_*.sv $(PROJECT_DIR)/*_tb.v $(PROJECT_DIR)/*_tb.sv)
SOURCES := $(RTL_FILES) $(TB_FILES)

.PHONY: help list check-project compile test wave lint clean

help:
	@printf '%s\n' \
	  '50 RTL Design Challenges — project commands' \
	  '  make list' \
	  '  make compile PROJECT=13    Compile all RTL and testbench sources' \
	  '  make test PROJECT=13       Compile and simulate, checking for failure markers' \
	  '  make wave PROJECT=13       Open generated VCD in Surfer (run test first)' \
	  '  make lint PROJECT=13       Lint RTL with Verilator (without testbench)' \
	  '  make clean PROJECT=13      Remove only .build/13' \
	  '' \
	  'PROJECT accepts 1, 01, 13, etc. No tracked design or waveform files are changed.'

list:
	@find 50_RTL_Designs -mindepth 1 -maxdepth 1 -type d -name '[0-9][0-9]_*' -printf '%f\n' | sort

check-project:
	@if [[ -z '$(PROJECT)' || -z '$(PROJECT_DIR)' || ! -d '$(PROJECT_DIR)' ]]; then \
	  echo 'ERROR: Select an existing project number, e.g. PROJECT=13'; \
	  echo 'Run: make list'; \
	  exit 2; \
	fi
	@if [[ -z '$(RTL_FILES)' || -z '$(TB_FILES)' ]]; then \
	  echo 'ERROR: Expected RTL and tb_*.v or *_tb.v in $(PROJECT_DIR)'; \
	  exit 2; \
	fi

compile: check-project
	@mkdir -p '$(BUILD_DIR)'
	@echo 'Compiling $(PROJECT_DIR)'
	@$(IVERILOG) -g2012 -Wall -o '$(BUILD_DIR)/sim.out' $(SOURCES)
	@echo 'Build: $(BUILD_DIR)/sim.out'

test: compile
	@set -eo pipefail; \
	  cd '$(BUILD_DIR)'; \
	  $(VVP) sim.out | tee run.log; \
	  if grep -Eiq '(^|[[:space:]])FAIL([[:space:]:|]|$$)|TEST FAILED|VERIFICATION FAILED' run.log; then \
	    echo 'ERROR: Testbench printed a failure marker. Review .build/$(PROJECT_ID)/run.log'; \
	    exit 1; \
	  fi; \
	  echo 'Simulation finished without detected FAIL markers.'; \
	  echo 'Review testbench pass/fail totals: absence of FAIL output is not proof of correctness.'

wave: check-project
	@set -eu; \
	  if [[ ! -d '$(BUILD_DIR)' ]]; then echo 'ERROR: Run make test PROJECT=$(PROJECT) first'; exit 2; fi; \
	  vcd=$$(find '$(BUILD_DIR)' -maxdepth 1 -type f -name '*.vcd' -print -quit); \
	  if [[ -z "$$vcd" ]]; then echo 'ERROR: No generated VCD found. Run make test PROJECT=$(PROJECT) first'; exit 2; fi; \
	  echo "Opening $$vcd"; \
	  $(SURFER) "$$vcd"

lint: check-project
	@echo 'Linting RTL in $(PROJECT_DIR)'
	@$(VERILATOR) --lint-only -Wall -Wno-fatal $(RTL_FILES)

clean: check-project
	@rm -rf -- '$(BUILD_DIR)'
	@echo 'Removed generated build files only: $(BUILD_DIR)'
