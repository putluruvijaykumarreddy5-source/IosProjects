//
//  Mony.swift
//  Demo
//
//  Created by KITS on 15/12/26.
//

import Foundation

extension Double {
    var currency: String {
        String(format: "₹%.2f", self)
    }
    var roundedToPaise: Double {
        (self * 100).rounded() / 100
    }
}

