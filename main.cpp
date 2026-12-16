#include <iostream>
#include "RoboticArm.h"

int main() {
    RoboticArm arm(0.0, 0.0, 0.0);

    std::cout << "Posicion inicial: (" << arm.getX() << ", " << arm.getY() << ", " << arm.getZ() << ")" << std::endl;
    std::cout << "Sujetando objeto: " << (arm.isHolding() ? "Si" : "No") << std::endl;

    std::cout << "\nMoviendo brazo a (10.5, 20.0, 5.2)..." << std::endl;
    arm.move(10.5, 20.0, 5.2);
    std::cout << "Posicion actual: (" << arm.getX() << ", " << arm.getY() << ", " << arm.getZ() << ")" << std::endl;

    std::cout << "\nCogiendo objeto..." << std::endl;
    arm.grab();
    std::cout << "Sujetando objeto: " << (arm.isHolding() ? "Si" : "No") << std::endl;

    std::cout << "\nMoviendo brazo a (0.0, 15.0, 8.0) y soltando objeto..." << std::endl;
    arm.move(0.0, 15.0, 8.0);
    arm.release();
    std::cout << "Posicion final: (" << arm.getX() << ", " << arm.getY() << ", " << arm.getZ() << ")" << std::endl;
    std::cout << "Sujetando objeto: " << (arm.isHolding() ? "Si" : "No") << std::endl;

    return 0;
}