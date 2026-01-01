
import Foundation

struct DataBaseUser {
    let name: String
    let isPremier: Bool
    let order: Int
}

let AllUsers = [
    DataBaseUser(name: "Dul", isPremier: true, order: 1050),
    DataBaseUser(name: "Sok", isPremier: false, order: 50),
     DataBaseUser(name: "Sai", isPremier: true, order: 30),
     DataBaseUser(name: "Vanda", isPremier: false, order: 150),
    DataBaseUser(name: "Kao", isPremier: false, order: 450),
     DataBaseUser(name: "Dara", isPremier: true, order: 1050),
]

// use replace for loop.......


let userPremier: [DataBaseUser] = AllUsers.filter {user in user.isPremier}

print(userPremier)

let userPremier1: [DataBaseUser] = AllUsers.filter({$0.isPremier})

print("------")
print(userPremier1)
//--------- sort
print("------sort-----")

let userSort: [DataBaseUser] = AllUsers.sorted { user1, user2 in
    return  user1.order < user2.order
    }

let userSort2: [DataBaseUser] = AllUsers.sorted(by: {$0.name < $1.name})
//print(userSort2)
// sort


let userMap: [String] = AllUsers.map { user in
    return user.name
    }
let userMap1: [String] = AllUsers.map { $0.name }
print(userMap1)
