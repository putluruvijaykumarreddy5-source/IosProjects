//
//  SavingsAccount.swift
//  Demo
//
//  Created by KITS on 15/12/26.
//
class SavingsAccount: BankAccount {
    override var minimumAllowedBalance: Double {
        1000
    }
    override var accountType: String {
        "Savings Account"
    }
}

