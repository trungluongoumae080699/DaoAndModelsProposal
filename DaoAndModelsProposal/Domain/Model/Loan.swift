import SwiftData
import Foundation

@Model
class Loan{
    var id: UUID
    //For the same reason as Investment, I have omitted initial amount.
    var currentAmount: Int
    //The game is much more scaleable if we use round to measure the amount of time player has to repay their debt. Say, what if in the future there are more players in a game? If the game has 20 players, and the player has only 20 turns till repay, this means they pretty much have no opportunity to take action to earn extra money?
    //One more question, will the initials roundsTillDue be fixed? Or is it randomized
    var roundsTillDue: Int
    //Are interest rates fixed, or randomized for each type of loan. If it is fixed, shouldn'we store it in the Game object under a nested object called gameBalancing?
    
    
    init(
        id: UUID = UUID(),
        currentAmount: Int,
        roundsTillDue: Int
    ){
        self.id = id
        self.currentAmount = currentAmount
        self.roundsTillDue = roundsTillDue
    }
}
