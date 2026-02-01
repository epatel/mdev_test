info: menu select

# OS Detection for cross-platform compatibility
ifeq ($(OS),Windows_NT)
    OPEN_CMD = start
    PYTHON = python
else
    UNAME_S := $(shell uname -s)
    ifeq ($(UNAME_S),Darwin)
        OPEN_CMD = open
    else
        OPEN_CMD = xdg-open
    endif
    PYTHON = python3
endif

VENV_DIR = .venv
VENV_PYTHON = $(VENV_DIR)/bin/python
VENV_PIP = $(VENV_DIR)/bin/pip

# Get mdev_widgets commit hash from pubspec.lock and construct server path
MDEV_COMMIT = $(shell grep -A 5 'mdev_widgets:' pubspec.lock | grep 'resolved-ref:' | awk '{gsub(/"/, ""); print $$2}')
MDEV_SERVER_DIR = $(HOME)/.pub-cache/git/mdev_widgets-$(MDEV_COMMIT)/mdev_widgets/server

menu:
	echo "1 make server             - Run the Python config server"
	echo "2 make app                - Run the app in Chrome"
	echo "3 make all                - Run server (background) and app"
	echo "4 make analyze            - Analyze the project"
	echo "5 make test               - Run Flutter tests"
	echo "6 make test-server        - Run Python server tests"
	echo "7 make build              - Build the app for web"
	echo "8 make clean              - Clean build artifacts"
	echo "9 make pub-get            - Get dependencies"
	echo "10 make stop-server       - Stop any running server"
	echo "11 make dashboard         - Open the config dashboard in browser"
	echo "12 make venv              - Setup Python virtual environment"

select:
	read -p ">>> " P ; make menu | grep "^$$P " | cut -d ' ' -f2-3 ; make menu | grep "^$$P " | cut -d ' ' -f2-3 | bash

1 2 3 4 5 6 7 8 9 10 11 12:
	make menu | grep "^$@ " | cut -d ' ' -f2-3 | bash

.SILENT:

.PHONY: info menu select server app all analyze test test-server build clean pub-get stop-server dashboard server-bg venv venv-check

# Setup Python virtual environment
venv:
	echo "Creating virtual environment..."
	$(PYTHON) -m venv $(VENV_DIR)
	echo "Installing dependencies..."
	$(VENV_PIP) install -r $(MDEV_SERVER_DIR)/requirements.txt
	echo "Virtual environment ready at $(VENV_DIR)"

# Check if venv exists, create if not
venv-check:
	test -d $(VENV_DIR) || make venv

# Run the Python config server
server: venv-check
	cd $(MDEV_SERVER_DIR) && $(CURDIR)/$(VENV_PYTHON) config_server.py --no-reload

# Run server in background
server-bg: venv-check
	echo "Starting config server in background..."
	cd $(MDEV_SERVER_DIR) && $(CURDIR)/$(VENV_PYTHON) config_server.py --no-reload &
	sleep 1

# Run the Flutter app
app:
	flutter run -d chrome

# Run both server and app (server stops when app closes)
all: venv-check
	cd $(MDEV_SERVER_DIR) && $(CURDIR)/$(VENV_PYTHON) config_server.py --no-reload & sleep 1; flutter run -d chrome; pkill -f "config_server.py --no-reload"

# Analyze code
analyze:
	flutter analyze

# Run Flutter tests
test:
	flutter test

# Run Python server tests
test-server: venv-check
	cd $(MDEV_SERVER_DIR) && $(CURDIR)/$(VENV_PYTHON) -m pytest tests/ -v

# Build for web
build:
	flutter build web

# Clean build artifacts
clean:
	flutter clean

# Get dependencies
pub-get:
	flutter pub get

# Stop any running server
stop-server:
	pkill -f "config_server.py" 2>/dev/null || echo "No server running"

# Open the config dashboard
dashboard:
	$(OPEN_CMD) http://localhost:8080
