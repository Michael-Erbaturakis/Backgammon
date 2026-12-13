.PHONY: debug release run clean

debug:
	mkdir -p bin build build/debug
	fpc @build.cfg src/Main.pas

release:
	mkdir -p bin build build/release
	fpc @build.cfg -dRELEASE src/Main.pas

run: debug
	mkdir -p bin build build/debug
	./bin/Main

clean:
	rm -rf build/* bin/*
