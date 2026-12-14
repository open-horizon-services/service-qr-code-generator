# Make targets for the QR code generator service.
#
# Adapted from the org-standard Makefile layout (see service-mqtt), but
# trimmed to what actually exists in this repo: the app is the Flask
# server in qr_code_generator/qr_web.py (backed by qrcodegen.py), and
# there is no Dockerfile or horizon/ service definition here, so the
# docker/hzn targets from service-mqtt have no real paths to point at
# yet. `run` executes qr_web.py from inside qr_code_generator/ because
# it imports its sibling as a bare `from qrcodegen import ...`.

PYTHON ?= python3
APP_DIR := qr_code_generator
PY_SOURCES := $(APP_DIR)/qr_web.py $(APP_DIR)/qrcodegen.py

.PHONY: help init build run test clean

help:
	@echo "Targets: init build run test clean"

# Initialize the development environment: install the libraries the app
# actually imports (flask in qr_web.py, qrcode in qrcodegen.py).
init:
	$(PYTHON) -m pip install flask qrcode

# Build: byte-compile the app sources.
build:
	$(PYTHON) -m py_compile $(PY_SOURCES)

# Run the Flask app locally (qr_web.py serves on Flask's default port 5000).
run:
	cd $(APP_DIR) && $(PYTHON) qr_web.py

# Test: this repo has no test suite yet, so verify the app sources compile.
test: build
	@echo "test: compiled $(PY_SOURCES)"

clean:
	rm -rf $(APP_DIR)/__pycache__ __pycache__
