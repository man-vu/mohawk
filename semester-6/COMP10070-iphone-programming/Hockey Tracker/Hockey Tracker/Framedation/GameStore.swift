//
//  GameStore.swift
//  Hockey Tracker
//
//  Created by Man Vu Minh on 2021-03-07.
//

import Foundation
import UIKit

class GameStore {
    var allGames = [Game]()
    
    // The archiveURL closure property will determine the location of the file which will be named games.plist
    let gameArchiveURL: URL = {
        let documentDirectories = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
        let documentDirectory = documentDirectories.first!
        return documentDirectory.appendingPathComponent("games.plist")
    }()

    init() {
        do {
            
            let data = try Data(contentsOf: gameArchiveURL)
            let unarchiver = PropertyListDecoder()
            
            // attempt to unarchive the game data and put them into the array
            let games = try unarchiver.decode([Game].self, from: data)
            allGames = games
        } catch {
            print("Error reading in saved items: \(error)")
        }
        
        // registers an observer for when the app enters background
        let notificationCenter = NotificationCenter.default
        notificationCenter.addObserver(self,
                                       selector: #selector(saveChanges),
                                       name: UIScene.didEnterBackgroundNotification,
                                       object: nil)
    }
    
    @discardableResult func create() -> Game {
        let newGame = Game(random: false)
        
        allGames.append(newGame)
        
        return newGame
    }
    
    func delete(game: Game) {
        let index = allGames.firstIndex(of: game)
        allGames.remove(at: index!)
    }
    
    func move(from: Int, to: Int) {
        if (from != to) {
            let movedGame = allGames[from]
            
            allGames.remove(at: from)
            
            allGames.insert(movedGame, at: to)
        }
    }
    
    @objc func saveChanges() -> Bool {
        print("Saving items to: \(gameArchiveURL)")
        
        do {
            let encoder = PropertyListEncoder()
            let data = try encoder.encode(allGames)
            
            // Save the game data into the plist.
            try data.write(to: gameArchiveURL, options: [.atomic])
            print("Saved all of the games")
            
            return true
        } catch let encodingError {
            print("Error encoding allGames: \(encodingError)")
            return false
        }
    }
}
