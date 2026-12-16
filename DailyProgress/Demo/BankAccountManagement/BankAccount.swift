class BankAccount: AccountOperations {

    let accountNumber: Int
    let accountHolder: String
    private(set) var balance: Double
    var minimumAllowedBalance: Double {
        0
    }
    var accountType: String {
        "Bank Account"
    }
    init(accountNumber: Int, accountHolder: String, balance: Double) {
        self.accountNumber = accountNumber
        self.accountHolder = accountHolder
        self.balance = balance
    }
    func deposit(_ amount: Double) throws {
        guard amount > 0 else {
            throw BankingError.invalidAmount
        }
        balance += amount
    }
    func withdraw(_ amount: Double) throws {
        guard amount > 0 else {
            throw BankingError.invalidAmount
        }
        guard balance - amount >= minimumAllowedBalance else {
            throw BankingError.insufficientBalance
        }
        balance -= amount
    }
    func displayDetails() {
        print("Account Type   : \(accountType)")
        print("Account Number : \(accountNumber)")
        print("Account Holder : \(accountHolder)")
        print("Balance        : \(balance.currency)")
        print("Minimum Balance: \(minimumAllowedBalance.currency)")
    }
    deinit {
        print("Account \(accountNumber) released from memory")
    }
}

