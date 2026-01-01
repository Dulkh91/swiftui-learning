
import Foundation 

let myDictionary: [String: Bool] = ["Apple": true, "Banana": false]
print(myDictionary["Apple"])

let anotherDictionary: [Int: String] = [
    0: "Apple",
    123: "Orang"
]
let item1 = anotherDictionary[123]
print(item1)

// ---- dictionary -----
print("-------dicionary---------")

var khmerDictionary: [String: String] = [
    "khmer": "ខ្មែរ",
    "hello": "សួស្តីរ",
    "goodbye": "ជម្រាប់លា",
]
print(khmerDictionary["hello"])
khmerDictionary["morning"] = "ពេលព្រឹក"
print(khmerDictionary["morning"])

let textWord = "Hello I like learn swift because swift fast and safety"
let splitTextWord = textWord.split(separator: " ")
var countWord: [String: Int] = [:]



for word in splitTextWord{
    let w = String(word)
    if let count = countWord[w]{
        countWord[w] = count + 1
        
    }else{
        countWord[w] = 1
    }
    
}
print(countWord)

//---------
var studentScore: [String: Int] = [
    "Dul": 90,
    "Dinna": 89,
    "Vann" : 70,
    "Odom" : 80
]

for (name, score) in studentScore{
    if score >= 90 {
        print("name \(name) score \(score)")
    }
}



// merge two dictionary
var englishTokh: [String: String] = [
    "Cat": "ឆ្មា",
    "Dog": "ឆ្កែ",
    "Chicken": "មាន់"
]
var khmerToEng: [String: String] = [
    "ឡាន" : "Car",
    "ម៉ូតូ": "Motor",
    "កង់": "Bycycle"
]

for (kh, eng) in khmerToEng{
    englishTokh[eng] = kh
}

print(englishTokh["Motor"])

// roll
var dictRoll = Array(repeating: Int.random(in: 1...6), count: 1000)
var result : [Int: Int] = [:]

for roll in dictRoll {
    result[roll, default: 0] += 1
}


for (number, counter) in result.sorted(by: {$0.key > $1.key}){
    print("លេខ \(number) ចេញ \(counter) ដង")
}




































