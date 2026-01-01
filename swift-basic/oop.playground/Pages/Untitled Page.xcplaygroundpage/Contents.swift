class Bank {
    private var balance: Double = 0.0
    
    func depos(amount: Double) {
        balance += amount
    }

    func getBalance()->Double {
        return balance
    }

}


let account = Bank()
account.depos(amount: 500)

print(account.getBalance())
account.depos(amount: 600)
print(account.getBalance())
