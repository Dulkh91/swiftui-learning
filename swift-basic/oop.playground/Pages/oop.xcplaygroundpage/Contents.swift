import UIKit


class Person {
    var name: String
    var age: Int
    
    init(name: String, age: Int){
        self.name = name 
        self.age = age
    }
    
    func sayGreet() {
        print("Hello my name \(name) age \(age)")
    }
    
    func birthDaty() {
        age += 1
        print("My birtday \(age) year")
    }


}

class Student:Person {
    var studentId: String    
    var grade: Int = 12
    
  init(name: String, age: Int, studentId: String) {
        self.studentId = studentId    
        super.init(name: name, age: age)
    }
    func hiGreet() {
        print("Hi \(name) age \(age) id: \(studentId)")
    }

}

let dul = Student(name: "Dul Ros", age: 28, studentId: "uuii88")

dul.birthDaty()
dul.hiGreet()
dul.
















