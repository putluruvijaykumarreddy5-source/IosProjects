//
//  BankEntry.swift
//  Demo
//
//  Created by KITS on 15/12/26.
//

import Foundation


func display(){
    let bank = AccountManager()
    var isRunning = true
    func readInput() -> String {
        readLine()?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
    }
    while isRunning {
        print("""
    ===========================================
                Bank Account manage
    ========================================
    1. Create Account
    2. View Account Details
    3. Deposit Money
    4. Withdraw Money
    5. Transfer Money
    6. Display All Accounts
    7. Transaction History
    8. Exit
    
    Enter your choice:
    """)
        
        guard let option = Int(readInput()) else {
            print("Invalid menu choice!")
            continue
        }
        
        switch option {
            
        case 1:
            
            print("Enter account holder name:")
            let name = readInput()
            
            print("Enter account number:")
            guard let number = Int(readInput()) else {
                print("Invalid account number!")
                continue
            }
            
            print("""
        Select Account Type:
        1. Savings Account
        2. Current Account
        """)
            
            guard let typeChoice = Int(readInput()) else {
                print("Invalid account type!")
                continue
            }
            let type: AccountType
            switch typeChoice {
            case 1:type = .savings
            case 2:type = .current
            default:
                print("Invalid account type!")
                continue
            }
            
            print("Enter initial deposit:")
            guard let amount = Double(readInput()) else {
                print("Invalid amount!")
                continue
            }
            performTransaction(operation: {
                try
                bank.createAccount(
                    name: name,
                    accountNumber: number,
                    initialDeposit: amount,
                    type: type
                )
                
            },completion: { success in
                if success{
                    print("Welcome, \(name)!")}})
        case 2:
            print("Enter account number:")
            guard let number = Int(readInput()) else {
                print("Invalid account number!")
                continue
            }
            bank.displayAccount(number)
        case 3:
            print("Enter account number:")
            guard let number = Int(readInput()) else {
                print("Invalid account number!")
                continue
            }
            print("Enter deposit amount:")
            guard let amount = Double(readInput()) else {
                print("Invalid amount!")
                continue
            }
            performTransaction(operation: {
                try bank.depositMoney(
                    accountNumber: number,
                    amount: amount)},
                               completion: { success in
                if success {
                    print("Transaction completed.")
                }})
        case 4:
            print("Enter account number:")
            guard let number = Int(readInput()) else {
                print("Invalid account number!")
                continue
            }
            print("Enter withdrawal amount:")
            guard let amount = Double(readInput()) else {
                print("Invalid amount!")
                continue
            }
            performTransaction(operation: {
                try bank.withdrawMoney(
                    accountNumber: number,
                    amount: amount )},
                               completion: { success in
                
                if success {
                    print("Transaction completed.")}})
            
        case 5:
            print("Enter sender account number:")
            guard let sender = Int(readInput()) else {
                print("Invalid account number!")
                continue
            }
            print("Enter receiver account number:")
            guard let receiver = Int(readInput()) else {
                print("Invalid account number!")
                continue
            }
            print("Enter transfer amount:")
            
            guard let amount = Double(readInput()) else {
                print("Invalid amount!")
                continue
            }
            performTransaction(operation: {
                try bank.transferMoney(
                    from: sender,
                    to: receiver,
                    amount: amount
                )
            }, completion: { success in
                if success {
                    print("Money transferred successfully!")
                }
            })
        case 6:
            bank.displayAllAccounts()
        case 7:
            print("Enter account number:")
            
            guard let number = Int(readInput()) else {
                print("Invalid account number!")
                continue
            }
            
            bank.displayTractionHistory(accountNumber: number)
        case 8:
            isRunning = false
            print("Thank you for using our banking application!")
        default:
            print("Invalid choice!")
        }
    }
}
