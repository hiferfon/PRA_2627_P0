# Definición de variables
CXX = g++
CXXFLAGS = -Wall -std=c++11

# Regla principal por defecto
all: main

# Enlace del ejecutable a partir de los ficheros objeto
main: main.o RoboticArm.o
	$(CXX) $(CXXFLAGS) -o main main.o RoboticArm.o

# Compilación de main.cpp
main.o: main.cpp RoboticArm.h
	$(CXX) $(CXXFLAGS) -c main.cpp

# Compilación de RoboticArm.cpp
RoboticArm.o: RoboticArm.cpp RoboticArm.h
	$(CXX) $(CXXFLAGS) -c RoboticArm.cpp

# Regla test: compila (si es necesario) y ejecuta el programa
test: all
	./main

# Regla clean: limpia los ficheros objeto y el ejecutable generado
clean:
	rm -f *.o main

# Declaración de reglas que no generan ficheros con su propio nombre
.PHONY: all test clean
