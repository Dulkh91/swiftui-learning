
import Foundation

protocol Vehicle {
    var speed: Double { get}
    func start()->String 
}



struct Car: Vehicle {
    var speed: Double
    func start() -> String {
        return "Car run speed \(speed)"
    }
}

let kia = Car(speed: 10.5)
print(kia)
