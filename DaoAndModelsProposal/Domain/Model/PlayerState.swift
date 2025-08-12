import SwiftData
import Foundation

@Model
class PlayerState {
    var id: UUID
    var type: PlayerType
    var account: Account?
    var money: Int
    var salary: Int
    var currentComfort: Double
    var currentBoardPosition: Int
    var investmentPortfolio: [Investment]
    var loanPortfolio: [Loan]
    var statusEffect: PlayerStatusEffect?
    
    init(id: UUID = UUID(),
         account: Account? = nil,
         type: PlayerType,
         money: Int,
         salary: Int,
         currentComfort: Double,
         currentBoardPosition: Int,
         investmentPortfolio: [Investment],
         loanPortfolio: [Loan],
         statusEffect: PlayerStatusEffect? = nil
    ) {
        self.id = id
        self.account = account
        self.type = type
        self.money = money
        self.salary = salary
        self.currentComfort = currentComfort
        self.currentBoardPosition = currentBoardPosition
        self.statusEffect = statusEffect
        self.investmentPortfolio = investmentPortfolio
        self.loanPortfolio = loanPortfolio
    }
}

