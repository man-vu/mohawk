//
//  Game.swift
//  Hockey Tracker
//
//  Created by Man Vu Minh on 2021-03-07.
//

import Foundation

// Modify the Game class to conform to the Codable protocol for data persistence
class Game: Equatable, Codable{
    var opponent: String
    
    
    var goals: Int {
        // Add a property observer to both goals and assists that ensures they don't go below 0.
        didSet {
            // If either goes below 0, set them to 0.
            if goals < 0 {
                goals = 0
            }
        }
    }
    var assists: Int {
        // Add a property observer to both goals and assists that ensures they don't go below 0.
        didSet {
            // If either goes below 0, set them to 0.
            if assists < 0 {
                assists = 0
            }
        }
    }
    var points: Int {
        // points is a computed property that returns the sum of goals and assists.
        get {
            return goals + assists
        }
    }
    var plusMinus: Int
    var gameDate: Date
    
    init(opponent: String, goals: Int, assists: Int, plusMinus: Int, gameDate: Date) {
        self.opponent = opponent
        self.goals = goals
        self.assists = assists
        self.plusMinus  = plusMinus
        self.gameDate = gameDate
    }

    
    static func ==(lhs: Game, rhs: Game) -> Bool {
        return lhs.opponent == rhs.opponent &&
            lhs.goals == rhs.goals &&
            lhs.assists == rhs.assists &&
            lhs.points == rhs.points &&
            lhs.plusMinus == rhs.plusMinus &&
            lhs.gameDate == rhs.gameDate
    }
}
