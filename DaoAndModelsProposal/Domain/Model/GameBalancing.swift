import SwiftUI
import Foundation

class GameBalancing {
    var coderBurnOutThreshold: Double
    var workerBurnOutThreshold: Double
    var blackCreditInterestRate: Double
    var bankLoanInterestRate: Double
    var initialBankLoanRoundsTillDue: Int
    var initialBlackCreditRoundsTillDue: Int
    var targetHousePrice: Int
    
    init(difficulty: GameDifficulty) {
        switch difficulty {
        case .easy:
            coderBurnOutThreshold = 0.9
            workerBurnOutThreshold = 0.9
            blackCreditInterestRate = 0.05
            bankLoanInterestRate = 0.02
            initialBankLoanRoundsTillDue = 10
            initialBlackCreditRoundsTillDue = 8
            targetHousePrice = 200000000
        case .normal:
            coderBurnOutThreshold = 0.8
            workerBurnOutThreshold = 0.8
            blackCreditInterestRate = 0.07
            bankLoanInterestRate = 0.03
            initialBankLoanRoundsTillDue = 8
            initialBlackCreditRoundsTillDue = 6
            targetHousePrice = 500000000
        case .hard:
            coderBurnOutThreshold = 0.7
            workerBurnOutThreshold = 0.7
            blackCreditInterestRate = 0.09
            bankLoanInterestRate = 0.04
            initialBankLoanRoundsTillDue = 6
            initialBlackCreditRoundsTillDue = 4
            targetHousePrice = 1000000000
        case .veryHard:
            coderBurnOutThreshold = 0.6
            workerBurnOutThreshold = 0.6
            blackCreditInterestRate = 0.12
            bankLoanInterestRate = 0.05
            initialBankLoanRoundsTillDue = 4
            initialBlackCreditRoundsTillDue = 3
            targetHousePrice = 2000000000
        }
    }
}

