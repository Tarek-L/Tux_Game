# ==========================================
#  CS CONCEPTS STAND - MASTER MAKEFILE
# ==========================================

CC = gcc
CPP = g++
GO = go
JAVA_C = javac
JAVA_R = java
RUST_C = rustc
PYTHON = python3
LUA = lua
BASH = bash

# ------------------------------------------
#  AUTO-DISCOVERY (Finding files in chal* dirs)
# ------------------------------------------
# We use $(wildcard ...) to find the files inside any folder starting with "chal"
SENSOR_SRC  = $(wildcard chal*/sensor.c)
LOCK_SRC    = $(wildcard chal*/lock.c)
AUTH_SRC    = $(wildcard chal*/auth.c)
GO_SRC      = $(wildcard chal*/main.go)
PY_STORE    = $(wildcard chal*/store.py)
PY_ASYNC    = $(wildcard chal*/asyncFun.py)
LUA_SRC     = $(wildcard chal*/brokenLength.lua)
BASH_SRC    = $(wildcard chal*/script.sh)

# NEW FILES
JAVA_SRC    = $(wildcard chal*/AdventureTime.java)
RUST_SRC    = $(wildcard chal*/borrow.rs)
CPP_SRC     = $(wildcard chal*/hero.cpp)

# ------------------------------------------
#  MENU
# ------------------------------------------
help:
	@echo "================================================="
	@echo "  AVAILABLE DEMO COMMANDS"
	@echo "================================================="
	@echo "  --- C Challenges ---"
	@echo "  make volatile      : Show Assembly Loop Deletion"
	@echo "  make run-const     : Run Const Hack"
	@echo "  make run-auth      : Run Buffer Overflow"
	@echo ""
	@echo "  --- The New Challenges ---"
	@echo "  make run-java      : Run ClassCastException Demo"
	@echo "  make run-rust      : Trigger Borrow Checker Error"
	@echo "  make run-cpp       : Trigger STL Map Error"
	@echo ""
	@echo "  --- Other Languages ---"
	@echo "  make run-go        : Run Go Slice Memory demo"
	@echo "  make run-store     : Run Python Mutable Default"
	@echo "  make run-async     : Run Python Async"
	@echo "  make run-lua       : Run Lua Length demo"
	@echo "  make run-bash      : Run Bash Whitespace demo"
	@echo "================================================="
	@echo "  make clean         : Remove all generated files"

# ==========================================
#  1. C: VOLATILE CHALLENGE
# ==========================================
volatile: safe.s broken.s
	@echo "[*] Done! Compare 'safe.s' and 'broken.s'"

safe.s: $(SENSOR_SRC)
	$(CC) -S -O0 $(SENSOR_SRC) -o safe.s

broken.s: $(SENSOR_SRC)
	$(CC) -S -O3 $(SENSOR_SRC) -o broken.s

# ==========================================
#  2. C: CONST CHALLENGE
# ==========================================
run-const: lock_hack
	@echo "[*] Running Const Hack..."
	@./lock_hack

lock_hack: $(LOCK_SRC)
	$(CC) -Wno-discarded-qualifiers $(LOCK_SRC) -o lock_hack

# ==========================================
#  3. C: BUFFER OVERFLOW
# ==========================================
run-auth: auth_bin
	@echo "[*] Running Buffer Overflow..."
	@./auth_bin

auth_bin: $(AUTH_SRC)
	$(CC) -fno-stack-protector $(AUTH_SRC) -o auth_bin

# ==========================================
#  4. JAVA: CLASS CAST EXCEPTION (New)
# ==========================================
# Logic: Compile the java file, then run it using the classpath (-cp) of its directory
run-java:
	@echo "[*] Compiling Java Challenge..."
	@$(JAVA_C) $(JAVA_SRC)
	@echo "[*] Running AdventureTime..."
	@# $(dir ...) extracts the directory from the file path
	-$(JAVA_R) -cp $(dir $(JAVA_SRC)) AdventureTime

# ==========================================
#  5. RUST: BORROW CHECKER (New)
# ==========================================
run-rust:
	@echo "----------------------------------------------------"
	@echo "[*] Triggering Rust Borrow Checker..."
	@echo "----------------------------------------------------"
	@# The '-' ignores the error code so Make doesn't stop
	-$(RUST_C) $(RUST_SRC)

# ==========================================
#  6. C++: STL MAP ERROR (New)
# ==========================================
run-cpp:
	@echo "----------------------------------------------------"
	@echo "[*] Triggering C++ STL Template Error..."
	@echo "----------------------------------------------------"
	@# Pipe stderr to stdout (2>&1) and limit lines with head
	-$(CPP) $(CPP_SRC) -o hero_bin 2>&1 | head -n 20

# ==========================================
#  7. GO & SCRIPTS
# ==========================================
run-go:
	@echo "[*] Running Go Slice Demo..."
	$(GO) run $(GO_SRC)

run-store:
	@echo "[*] Running Python Store Demo..."
	$(PYTHON) $(PY_STORE)

run-async:
	@echo "[*] Running Python Async Demo..."
	$(PYTHON) $(PY_ASYNC)

run-lua:
	@echo "[*] Running Lua Length Demo..."
	$(LUA) $(LUA_SRC)

run-bash:
	@echo "[*] Running Bash Whitespace Demo..."
	-$(BASH) $(BASH_SRC)

# ==========================================
#  CLEANUP
# ==========================================
clean:
	@echo "[*] Cleaning up..."
	rm -f *.s *.o lock_hack auth_bin hero_bin
	# Clean up .class files in subdirectories
	find . -name "*.class" -type f -delete
