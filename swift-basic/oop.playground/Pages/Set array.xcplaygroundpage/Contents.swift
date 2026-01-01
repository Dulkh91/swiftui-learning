import Foundation

var apple: String = "Apple"
var banana: String = "Banana"

var fruit: [String] = ["Apple", "Banana"]

var fruit1: Array<String> = [apple,banana]

print(fruit)
print("Array type \(fruit1)")

var fruit2: [String] = fruit + ["Coconate"]

print(fruit2)


fruit.append(contentsOf: ["Coconate", "Mango"])

print(fruit)

//Index

let firstIndex = fruit.indices.first
let lastIndex = fruit.indices.last
let indexOf = fruit.indices(of: "Banana")


print(firstIndex)
print(lastIndex)
print(indexOf)

fruit.append("Draon Fruit")
fruit.insert("Water Melon", at: 1)
fruit.insert(contentsOf: ["Papaya", "Orang"], at: 4)
print(fruit)
//Remove


if fruit.indices.contains(0){
    fruit.remove(at: 0)
}
// ---fruit.removeAll()
print(fruit)

struct Products {
    let produc: String    
    let price: Int
}

let productItem: [Products] = [
    Products(produc: "Coffee", price: 500),
    Products(produc: "Shoe", price: 400),
    Products(produc: "Tea", price: 450),
    Products(produc: "Suger", price: 700),
    Products(produc: "Ice", price: 200),
    Products(produc: "Suger", price: 700),
]
print(productItem)


var finalPro: [String] = ["apple", "coconate", "apple"]
print(finalPro)

var finalPro1: Set<String> = ["apple", "coconate", "apple"]
print(finalPro1)

print(productItem[1...3])




