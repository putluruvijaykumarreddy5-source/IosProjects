class SavingsAccount: BankAccount {

    override var minimumAllowedBalace: Double {
        1000
    }

    override var accountType: String {
        "Savings Account"
    }
}
