CXX = g++
CXXFLAGS = -std=c++17 -O3 -Wall

all: studentas.dll programa.exe

studentas.dll: studentas.cpp studentas.h zmogus.h
	$(CXX) $(CXXFLAGS) -shared -o studentas.dll studentas.cpp -Wl,--out-implib,libstudentas.a

programa.exe: main.cpp funkcijos.cpp studentas.dll
	$(CXX) $(CXXFLAGS) -o programa.exe main.cpp funkcijos.cpp -L. -lstudentas

clean:
	rm -f *.o *.a *.dll *.exe