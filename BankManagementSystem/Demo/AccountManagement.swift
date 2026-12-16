import Foundation


//Custom Banking Errors


enum BankingError:Error{
    case accountNotFound
    case invalidAmount
    case insufficentBaklance
    case accountAlreadyExits
    case sameAccountTransfer
}

protocol AccountOperations{
    func deposit(_ amount: Double)throws
    func withdraw(_ amount: Double)throws
    func displayDetails()
}


class BankAccount:AccountOperations{
    let accountNumber:Int
    let accountHolder:String
    private(set) var balance:Double
    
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
        guard amount > 0 else{
            throw BankingError.invalidAmount
        }
        balance -= amount
    }
    func displayDetails() {
        print("-------------------")
        print("Account Number :  \(accountNumber)")
        print("Account Holder :  \(accountHolder)")
        print("Balance : \(balance)")
        print("-----------------------")
    }
    deinit {
        print("Account \(accountNumber) released from memory")
    }
}


extension Double {
    var currency: String {
        String(format: "₹%.2f", self)
    }
}



