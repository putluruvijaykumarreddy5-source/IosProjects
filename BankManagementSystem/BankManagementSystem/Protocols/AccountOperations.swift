import Foundation
protocol AccountOperations {
    func desposit(_ amount: Double) throws
    func withdraw(_ amount: Double)throws
    func displayBalance()
}
