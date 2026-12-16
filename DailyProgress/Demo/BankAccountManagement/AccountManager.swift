//
//  AccountManager.swift
//  Demo
//
//  Created by KITS on 15/12/26.
//

import Foundation
class AccountManager {
    
    private var accounts: [Int: BankAccount] = [:]
    private var transactions: [Transction] = []
    
    func createAccount(
        name: String,
        accountNumber: Int,
        initialDeposit: Double,
        type: AccountType
    ) throws {
        guard accounts[accountNumber] == nil else {
            throw BankingError.accountAlreadyExists
        }
        guard initialDeposit >= 0 else {
            throw BankingError.invalidAmount
        }
        let account: BankAccount
        switch type {
        case .savings:
            guard initialDeposit >= 500 else {
                throw BankingError.minimumBalanceRequired
            }
            account = SavingsAccount(
                accountNumber: accountNumber,
                accountHolder: name,
                balance: initialDeposit)
        case .current:
            account = CurrentAccount(
                accountNumber: accountNumber,
                accountHolder: name,
                balance: initialDeposit)
        }
        accounts[accountNumber] = account
        print("Account created successfully!")
    }
    func findAccount(_ accountNumber: Int) -> BankAccount? {
        accounts[accountNumber]
    }
    
    
    func depositMoney(accountNumber: Int, amount: Double) throws {

        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }

        try account.deposit(amount)

        let transaction = Transction(
            accountNumber: accountNumber,
            type: .deposit,
            amount: amount,
            Details: "Money deposited"
        )

        transactions.append(transaction)

        print("Deposit successful! New balance: \(account.balance.currency)")
    }
    
    func withdrawMoney(accountNumber: Int, amount: Double) throws {
        
        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }
        
        try account.withdraw(amount)
        
        
        let transaction = Transction (
            accountNumber: accountNumber,
            type: .withdrawal,
            amount: amount,
            Details: "Money withdrawn"
        )
        transactions.append(transaction)
        
        print("Withdrawal successful! Remaining balance: \(account.balance.currency)")
    }
    
    func transferMoney(
        from senderNumber: Int,
        to receiverNumber: Int,
        amount: Double
    ) throws {
        
        guard senderNumber != receiverNumber else {
            throw BankingError.sameAccountTransfer
        }
        guard let sender = findAccount(senderNumber),
              let receiver = findAccount(receiverNumber) else {
            throw BankingError.accountNotFound
        }
        guard amount > 0 else {
            throw BankingError.invalidAmount
        }
        
        try sender.withdraw(amount)
        try receiver.deposit(amount)
        
        transactions.append(Transction(accountNumber: senderNumber, type: .transfer, amount: amount, Details: "Transfered to account \(receiverNumber)"))
        
        
        transactions.append(Transction(accountNumber: receiverNumber, type: .transfer, amount: amount, Details: "Receved from sccount  \(senderNumber)"))
        
        print("Transfer successful!")
    }
    
    
    
    
    
    
    
    func displayAccount(_ accountNumber: Int) {
        
        guard let account = findAccount(accountNumber) else {
            print("Account not found!")
            return
        }
        
        account.displayDetails()
    }
    
    
    
    
    
    
    func displayAllAccounts() {
        
        guard !accounts.isEmpty else {
            print("No accounts available.")
            return
        }
        print("\nACCOUNT NUMBER     NAME          BALANCE")
        for account in accounts.values.sorted(by: {
            $0.accountNumber < $1.accountNumber})
        {
            print("\(account.accountNumber)  \(account.accountHolder)  \(account.balance.currency)")
        }
    }
    
    
   
    func displayTractionHistory(accountNumber: Int) {

        let accountTransactions = transactions.filter {
            $0.accountNumber == accountNumber
        }

        guard !accountTransactions.isEmpty else {
            print("No transaction history available.")
            return
        }

        print("Transaction History")

        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy"

        for transaction in accountTransactions {
            print("""
            Transaction ID: \(transaction.transactionID)
            Type: \(transaction.type)
            Amount: \(transaction.amount.currency)
            Date: \(formatter.string(from: transaction.date))
            Details: \(transaction.details)
            """)
        }
    }
}
