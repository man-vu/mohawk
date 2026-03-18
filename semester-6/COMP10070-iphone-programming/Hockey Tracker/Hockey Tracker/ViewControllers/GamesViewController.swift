//
//  GamesTableViewController.swift
//  Hockey Tracker
//
//  Created by Man Vu Minh on 2021-03-07.
//

//I, Man Vu, student number 000801665, certify that this material is my original work.
//No other person's work has been used without due acknowledgement and I have not made mywork available to anyone else.

import UIKit

class GamesViewController: UITableViewController {
    var gameStore: GameStore!

    @IBAction func addNewGame(_ sender: Any) {
        // Create a new game and add it to the store
        let newGame = gameStore.create()
        
        // Figure out where that game is in the array
        if let index = gameStore.allGames.firstIndex(of: newGame) {
            let indexPath = IndexPath(row: index, section: 0)
            
            // Insert this new row into the table
            tableView.insertRows(at: [indexPath], with: .automatic)
        }
        updateStatistics()
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        print("GamesViewController is loaded")
        
        // Uncomment the following line to preserve selection between presentations
        // self.clearsSelectionOnViewWillAppear = false

        // Uncomment the following line to display an Edit button in the navigation bar for this view controller.
        self.tableView.rowHeight = 50
        self.navigationItem.leftBarButtonItem = self.editButtonItem
    }

    // MARK: - Table view data source
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return gameStore.allGames.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "GameCell", for: indexPath) as! GameCell

        let game = gameStore.allGames[indexPath.row]
        
        if (game.opponent == "") {
            cell.textLabel?.text = "New game, detail required"
            cell.imageView?.image = UIImage(named: "blank")
        } else {
            // Configure the cell...
            cell.textLabel?.text = "\(game.opponent) - \(getDateFormatter().string(from: game.gameDate)) - \(game.points) \(game.points == 1 ? "point" : "points")"
            
            if (game.plusMinus < 0) {
                cell.imageView?.image = UIImage(named: "red")
            } else if (game.plusMinus == 0) {
                cell.imageView?.image = UIImage(named: "yellow")
            } else {
                cell.imageView?.image = UIImage(named: "green")
            }
        }
        return cell
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // If the trigger segue is the "showItem" segue
        switch segue.identifier {
        case "showItem":
            // Carefully Check back button
            let totalPoints = gameStore.allGames.map({$0.points}).reduce(0, +)
            
            if (totalPoints > 0) {
                let backItem = UIBarButtonItem()
                backItem.title = navigationItem.title
                navigationItem.backBarButtonItem = backItem
            } else {
                navigationItem.backBarButtonItem = nil
            }
            
            // Figure out which row was just tapped
            if let row = tableView.indexPathForSelectedRow?.row {
                // Get the item associated with this row and pass it along
                let game = gameStore.allGames[row]
                let detailViewController = segue.destination as! DetailViewController
                detailViewController.game = game
            }
        default:
            preconditionFailure("Unexpected segue identifier.")
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        tableView.reloadData()
        updateStatistics()
    }
    
    fileprivate func updateTitle(_ totalGames: Int, _ totalPoints: Int) {
        if (totalGames == 0) {
            navigationItem.title = "No Games"
        } else {
            navigationItem.title = "\(totalGames) \(totalGames == 1 ? "Game" : "Games") - \(totalPoints) \(totalPoints == 1 ? "Point" : "Points")"
        }
    }
    
    func updateStatistics() {
        let totalPoints = gameStore.allGames.map({$0.points}).reduce(0, +)
        let totalGames = gameStore.allGames.count
        
        updateTitle(totalGames, totalPoints)
    }
    
    
    // Override to support editing the table view.
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            // Delete the row from the data source
            let game = gameStore.allGames[indexPath.row]
            
            gameStore.delete(game: game)
            
            tableView.deleteRows(at: [indexPath], with: .fade)
            
            updateStatistics()
        } else if editingStyle == .insert {
            // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
        }
    }

    // Override to support rearranging the table view.
    override func tableView(_ tableView: UITableView, moveRowAt fromIndexPath: IndexPath, to destinationIndexPath: IndexPath) {
        gameStore.move(from: fromIndexPath.row, to: destinationIndexPath.row)
    }
}
