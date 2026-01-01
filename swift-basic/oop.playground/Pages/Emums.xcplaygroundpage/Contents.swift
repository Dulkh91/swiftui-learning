import  SwiftUI

//Enum is the same as Struct except we know all case at runtime


struct CarModel{
    let brand: CarBrand
    let model: String
}

struct CarBrand{
    let title: String
}

let car1 = CarModel(brand: CarBrand(title: "BMW"), model: <#T##String#>)
