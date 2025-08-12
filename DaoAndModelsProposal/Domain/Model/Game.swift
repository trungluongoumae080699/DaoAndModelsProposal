import SwiftData
import Foundation

/*
 Instead of creating a the SavedGameModel, why do we not just save this entire game? The Player objects pretty much record the current state of each palyer. This object will be create when a new game is started and persisted into the local database. When a game is saved, the object is updated. When a saved game is loaded, it is returned from the local database
 */
@Model
class Game {
    var gameId: UUID
    var turnCount: Int
    /*
     This helps accounting for 2 scenario, user exit the game before the dice is rolled, and user exiting game after the dice is rolled. For the former scenario, the game will allow the user to roll the dice after they resume.
     For the latter scenario, the user will not be allowed to roll the dice. As a result, it is necessary that we autosave at 2 stages during the user's turn.
     After the dice has been rolled, and right when the user make their decision on an event (Make sure the save the game before showing the user the status of their action, we wouldn't want users to force restart an action just because of negative effect)
     */
    var diceResult: Int = 0 // dice == 0 means the user has not rolled
    var roundCount: Int //According to you, we are supposed to skip round, not turn yesterday. It is essential that we keep track what round the user is in for save and game resume
    var roundIsOver: Bool //This property is essential to keep track of the current state of the round when the player resumes the game. A round is over when all players have rolled the dice and made their decision
    var currentPlayerIndex: Int //This property is necessary to let the game know which player's turn it is when the game is resumed
    var players: [PlayerState]
    var difficulty: GameDifficulty
    //This property will allow us to add More GameBalancing feature in the future. Game parameters influenced by the game's difficulty will be stored here
    var gameBalancing: GameBalancing
    var gameThumbnail: Data?
    var startedDate: Date
    var lastSavedDate: Date
    var gameStatus: GameStatus
    
    
    
    init(
        gameId: UUID = UUID(),
        turnCount: Int,
        diceResult: Int,
        roundCount: Int,
        roundIsOver: Bool,
        currentPlayerIndex: Int,
        difficulty: GameDifficulty,
        players: [PlayerState],
        gameStatus: GameStatus,
        startedDate: Date,
        gameThumbnail: Data? = nil
        
    ){
        self.gameId = gameId
        self.turnCount = turnCount
        self.diceResult = diceResult
        self.roundCount = roundCount
        self.roundIsOver = roundIsOver
        self.currentPlayerIndex = currentPlayerIndex
        self.difficulty = difficulty
        self.players = players
        self.gameBalancing = GameBalancing(difficulty: difficulty)
        self.gameStatus = gameStatus
        self.startedDate = startedDate
        self.lastSavedDate = startedDate
        self.gameThumbnail = gameThumbnail
        
    }
    
    //We do not need to persist ranking into the database. THe front end will call this function everytime they want to retrieve the ranking. This makes the game more flexible as players could be ranked in many more aspects without updating the disk everytime the rank updates
    func rankPlayerByMoney() -> [PlayerState] {
        
    }
    
    func rankPlayerByComfortLevel() -> [PlayerState] {
        
    }
    
}

