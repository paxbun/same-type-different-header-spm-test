all: \
	Frameworks/FirstCLibrary.xcframework/macos-arm64/libfirstclibrary.a \
	Frameworks/SecondCLibrary.xcframework/macos-arm64/libsecondclibrary.a

Frameworks/FirstCLibrary.xcframework/macos-arm64/libfirstclibrary.a: C/.build/FirstCLibrary.o
	ar rvs Frameworks/FirstCLibrary.xcframework/macos-arm64/libfirstclibrary.a C/.build/FirstCLibrary.o

C/.build/FirstCLibrary.o: C/FirstCLibrary.c Frameworks/FirstCLibrary.xcframework/macos-arm64/headers/FirstCLibrary/FirstCLibrary.h
	mkdir -p C/.build
	clang C/FirstCLibrary.c -IFrameworks/FirstCLibrary.xcframework/macos-arm64/headers/FirstCLibrary -o C/.build/FirstCLibrary.o -c

Frameworks/SecondCLibrary.xcframework/macos-arm64/libsecondclibrary.a: C/.build/SecondCLibrary.o
	ar rvs Frameworks/SecondCLibrary.xcframework/macos-arm64/libsecondclibrary.a C/.build/SecondCLibrary.o

C/.build/SecondCLibrary.o: C/SecondCLibrary.c Frameworks/SecondCLibrary.xcframework/macos-arm64/headers/SecondCLibrary/SecondCLibrary.h
	mkdir -p C/.build
	clang C/SecondCLibrary.c -IFrameworks/SecondCLibrary.xcframework/macos-arm64/headers/SecondCLibrary -o C/.build/SecondCLibrary.o -c
