//
//  TransctionHistory.swift
//  Demo
//
//  Created by KITS on 15/12/26.
//\




import Foundation



struct Transction {
    let transactionID:UUID
    let accountNumber:Int
    let type: TransactionType
    let amount: Double
    let date: Date
    let details: String
    
    init(
         accountNumber: Int,
         type: TransactionType,
         amount: Double,
         Details: String)

    {
        self.transactionID = UUID()
        self.accountNumber = accountNumber
        self.type = type
        self.amount = amount
        self.date = Date()
        self.details = Details
    }
}


