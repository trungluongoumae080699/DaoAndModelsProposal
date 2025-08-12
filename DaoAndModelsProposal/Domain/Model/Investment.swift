import SwiftData
import Foundation

@Model
class Investment {
    var id: UUID
    var type: InvestmentType
    var currentAmount: Int // int is a much lighter data type than double. Moreover, since were are dealing with Vietnam Dong, we rarely get decimal
    // I don't think we need property for initial value. The initalAmount is what the player starts with, which we will set as the currentAmount value when we instantiate the game.
    // What is the point of the investmentDate property?
    
    init(
        id: UUID = UUID(),
        type: InvestmentType,
        currentAmount: Int = 0
    ){
        self.id = id
        self.type = type
        self.currentAmount = currentAmount
    }
}
