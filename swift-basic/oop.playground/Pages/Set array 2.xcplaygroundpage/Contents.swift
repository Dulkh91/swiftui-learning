import Foundation

var fruits: [String] = []

fruits.append(contentsOf: ["apple","coconut", "water melon"])
fruits.append("apple")
fruits.insert("Orang", at: 0)

let uniqueFruit = Set(fruits)

print(fruits)
print(uniqueFruit)

// ---------- 
print("------VIP customer---------")
var vipMember: Set<String> = ["Dul", "Dinna", "Vanda"]
var todayGuest = ["Vesna", "Dul", "Chor Nai", "Sao"]

for guest in todayGuest{
    if vipMember.contains(guest){
        print("\(guest) is VIP")
    }else{
        print(" \(guest) is Normal")
    }
}

//  --------
print("-------------- both---------")
var khmerStudnet: Set<String> = ["Dul", "Dinna", "Vanda", "Panha"]
var englishStudent: Set<String> = ["Van", "Kneun", "Dul", "But khmer", "Dinna"]

let bothClass = khmerStudnet.intersection(englishStudent)
print(bothClass)

let scores = [85, 92, 78, 92, 88, 85, 95, 78]
let uniqueScore = Set(scores).sorted()
print(uniqueScore)

  





