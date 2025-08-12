//
//  Item.swift
//  DaoAndModelsProposal
//
//  Created by Trung Luong on 13/8/25.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
