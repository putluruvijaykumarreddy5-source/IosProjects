//
//  BankingError.swift
//  Demo
//
//  Created by KITS on 15/12/26.
//


enum BankingError: Error {
    case accountNotFound
    case invalidAmount
    case insufficientBalance
    case accountAlreadyExists
    case sameAccountTransfer
    case minimumBalanceRequired
}
