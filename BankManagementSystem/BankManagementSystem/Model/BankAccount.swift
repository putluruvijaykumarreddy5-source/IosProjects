import Foundation
class BankAccount:AccountOperations{
    
    let accountNumber:Int
    let accountHolder:String
    private(set) var balance:Double
    var minimumAllowedBalace:Double{
        0
    }
    var accountType:String {
        "Bank Account"
    }
    
    init(accountNumber: Int, accountHolder: String, balance: Double)
    throws {
        guard accountNumber > 0 else {
            throw BankingError.invalidAccountNumber
        }
        guard !accountHolder.trimmingCharacters(in: .whitespaces).isEmpty else {
            throw BankingError.invalidAccountName
        }
        guard balance >= 0 else {
            throw BankingError.invalidAmount
        }
        
        self.accountNumber = accountNumber
        self.accountHolder = accountHolder
        self.balance = balance
    }
    
    
    
    func desposit(_ amount: Double) throws {
        guard amount > 0 else {
            throw BankingError.invalidAmount
         }
        balance += amount
    }
    
    func withdraw(_ amount: Double) throws {
        guard amount > 0 else {
            throw BankingError.invalidAmount
        }
        
        guard balance - amount >= minimumAllowedBalace else {
            throw BankingError.insufficientBalance
        }
        balance -= amount
    }
    
    
    func displayBalance() {
        print("Account Number : \(accountNumber)")
        print("Account Type :\(accountType)")
        print("Account Name : \(accountHolder)")
        print("Balance : \(balance)")
        print("Minimum Balance :\(minimumAllowedBalace.currency)")
    }
    
    deinit {
        print("Account \(accountNumber) released from memory_")
    }
}
