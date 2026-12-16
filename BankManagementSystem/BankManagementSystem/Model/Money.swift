import Foundation

extension Double {

    var currency: String {
        String(format: "₹%.2f", self)
    }
}

