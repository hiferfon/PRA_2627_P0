all: bin/robotic_arm

bin/robotic_arm: RoboticArm.o main.o
	mkdir -p bin
	g++ RoboticArm.o main.o -o bin/robotic_arm

RoboticArm.o: RoboticArm.cpp RoboticArm.h
	g++ -c RoboticArm.cpp -o RoboticArm.o

main.o: main.cpp RoboticArm.h
	g++ -c main.cpp -o main.o

test: all
	./bin/robotic_arm

clean:
	rm -rf *.o *.gch *.pch bin