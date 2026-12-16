//
//  TransctionManagement.swift
//  Demo
//
//  Created by KITS on 15/12/26.
//


func performTransaction(
    operation: () throws -> Void,
    completion: (Bool) -> Void
)
{
    do {
        try operation()
        completion(true)
    } catch {
        printError(error)
        completion(false)
    }
}

func printError(_ error: Error) {
    switch error {
    case BankingError.accountNotFound:
        print("Error: Account not found!")
    case BankingError.invalidAmount:
        print("Error: Invalid amount!")
    case BankingError.insufficientBalance:
        print("Error: Insufficient balance!")
    case BankingError.accountAlreadyExists:
        print("Error: Account already exists!")
    case BankingError.sameAccountTransfer:
        print("Error: Cannot transfer to the same account!")
    case BankingError.minimumBalanceRequired:
        print("Error: Savings account requires a minimum balance of ₹500!")
    default:
        print("Unexpected error!")
    }
}
