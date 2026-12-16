//
//  CurrentAccount.swift
//  Demo
//
//  Created by KITS on 15/12/26.
//

class CurrentAccount: BankAccount {

    override var minimumAllowedBalance: Double {
        0
    }
    override var accountType: String {
        "Current Account"
    }
}
