import Foundation

class AccountManager {


    private var accounts: [Int: BankAccount] = [:]
    private var transactions: [TransctionHistory] = []

    func createAccount(
        name: String,
        accountNumber: Int,
        initialDeposit: Double,
        type: AccountType
    ) throws {

        guard accountNumber > 0 else {
            throw BankingError.invalidAccountNumber
        }

        guard !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw BankingError.invalidAccountName
        }

        guard accounts[accountNumber] == nil else {
            throw BankingError.accountAlreadyExists
        }

        guard initialDeposit >= 0 else {
            throw BankingError.invalidAmount
        }

        let account: BankAccount

        switch type {

        case .saveings:

            guard initialDeposit >= 500 else {
                throw BankingError.minimumBalanceRequired
            }

            account = try SavingsAccount(
                accountNumber: accountNumber,
                accountHolder: name,
                balance: initialDeposit
            )

        case .current:

            account = try CurrentAccount(
                accountNumber: accountNumber,
                accountHolder: name,
                balance: initialDeposit
            )
        }

        accounts[accountNumber] = account

        print("Account created successfully!")
    }


    func findAccount(_ accountNumber: Int) -> BankAccount? {
        accounts[accountNumber]
    }
    func depositMoney(
        accountNumber: Int,
        amount: Double
    ) throws {
        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }
        try account.desposit(amount)
        let transaction = TransctionHistory(
            accountNumber: accountNumber,
            type: .deposit,
            amount: amount,
            details: "Money deposited"
        )
        transactions.append(transaction)
        print("Deposit successful! New balance: \(account.balance.currency)")
    }
    func withdrawMoney(
        accountNumber: Int,
        amount: Double
    ) throws {
        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }

        try account.withdraw(amount)

        let transaction = TransctionHistory(
            accountNumber: accountNumber,
            type: .withdrawal,
            amount: amount,
            details: "Money withdrawn"
        )

        transactions.append(transaction)

        print("Withdrawal successful! Remaining balance: \(account.balance.currency)")
    }
    func transferMoney(
        from senderNumber: Int,
        to receiverNumber: Int,
        amount: Double
    ) throws {

        guard senderNumber != receiverNumber else {
            throw BankingError.sameAccountTransfer
        }

        guard let sender = findAccount(senderNumber),
              let receiver = findAccount(receiverNumber) else {
            throw BankingError.accountNotFound
        }

        guard amount > 0 else {
            throw BankingError.invalidAmount
        }

        try sender.withdraw(amount)

        do {
            try receiver.desposit(amount)
        } catch {
            try? sender.desposit(amount)
            throw error
        }

        transactions.append(
            TransctionHistory(
                accountNumber: senderNumber,
                type: .transfer,
                amount: amount,
                details: "Transferred to account \(receiverNumber)"
            )
        )

        transactions.append(
            TransctionHistory(
                accountNumber: receiverNumber,
                type: .transfer,
                amount: amount,
                details: "Received from account \(senderNumber)"
            )
        )

        print("Transfer successful!")
    }

    func displayAccount(_ accountNumber: Int) {

        guard let account = findAccount(accountNumber) else {
            print("Account not found!")
            return
        }

        account.displayBalance()
    }

    func displayAllAccounts() {

        guard !accounts.isEmpty else {
            print("No accounts available.")
            return
        }

        print("\nACCOUNT NUMBER    NAME    BALANCE")

        for account in accounts.values.sorted(by: {
            $0.accountNumber < $1.accountNumber
        }) {
            print(
                "\(account.accountNumber)  " +
                "\(account.accountHolder)  " +
                "\(account.balance.currency)"
            )
        }
    }


    func displayTransactionHistory(accountNumber: Int) {

        guard findAccount(accountNumber) != nil else {
            print("Account not found!")
            return
        }

        let accountTransactions = transactions.filter {
            $0.accountNumber == accountNumber
        }
        guard !accountTransactions.isEmpty else {
            print("No transaction history available.")
            return
        }
        print("Transaction History")
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy"
        for transaction in accountTransactions {
            print("""
            Transaction ID: \(transaction.transactionNumber)
            Type: \(transaction.type)
            Amount: \(transaction.amount.currency)
            Date: \(formatter.string(from: transaction.date))
            Details: \(transaction.details)
            """)
        }
    }
}
