//
//  Item 2.swift
//  SwiftDataFirst
//
//  Created by KITS on 15/12/26.
//


import Foundation
import SwiftData

@Model
class Item {

    var timestamp: Date

    init(timestamp: Date = .now) {
        self.timestamp = timestamp
        self.timestamp = timestamp

    }
}
