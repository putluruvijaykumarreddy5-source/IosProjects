//
//  AccountOperations.swift
//  Demo
//
//  Created by KITS on 15/12/26.
//

protocol AccountOperations {
    func deposit(_ amount: Double) throws
    func withdraw(_ amount: Double)throws
    func displayDetails()
}


