
import Foundation


struct TransctionHistory   {
    
    
    let transactionNumber: UUID
    let accountNumber: Int
    let type : TransctionType
    let amount: Double
    let date:Date
    let details: String
    
    
    init(accountNumber: Int, type: TransctionType, amount: Double, details: String) {
        self.transactionNumber = UUID()
        self.accountNumber = accountNumber
        self.type = type
        self.amount = amount
        self.date = Date()
        self.details = details
    }
}
