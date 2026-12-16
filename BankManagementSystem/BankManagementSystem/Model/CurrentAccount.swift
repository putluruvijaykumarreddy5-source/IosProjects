//
//  CurrentAccount.swift
//  BankManagementSystem
//
//  Created by KITS on 15/12/26.
//



class CurrentAccount: BankAccount {

    override var minimumAllowedBalace: Double{
        0
    }
    override var accountType: String {
        "Current Account"
    }
}
