import SwiftData
import Foundation

@Model
final class Account {
    var id: UUID
    var username: String
    private var passwordHash: String
    var email: String
    var gamesPlayed: Int
    var totalWins: Int
    var profileAvatar: String
    var bio: String
    
    init(
        id: UUID = UUID(),
        username: String,
        passwordHash: String,
        email: String,
        gamesPlayed: Int = 0,
        totalWins: Int = 0,
        profileAvatar: String = "",
        bio: String = ""
    ) {
        self.id = id
        self.username = username
        self.passwordHash = passwordHash
        self.email = email
        self.gamesPlayed = gamesPlayed
        self.totalWins = totalWins
        self.profileAvatar = profileAvatar
        self.bio = bio
    }
    
    // Example method to update the password hash
    func updatePasswordHash(_ newHash: String) {
        self.passwordHash = newHash
    }
}

