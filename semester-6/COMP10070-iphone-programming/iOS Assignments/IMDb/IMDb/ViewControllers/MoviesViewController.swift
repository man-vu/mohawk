//
//  MoviesCollectionViewController.swift
//  IMDb
//
//  Created by Man Vu Minh on 2021-03-14.
//

//I, Man Vu, student number 000801665, certify that this material is my original work.
//No other person's work has been used without due acknowledgement and I have not made mywork available to anyone else.

import UIKit

private let reuseIdentifier = "Cell"

class MoviesViewController: UICollectionViewController {
    var movieStore: MovieStore!
    var imageStore: ImageStore!

    override func viewDidLoad() {
        super.viewDidLoad()

        // Register cell classes
        self.collectionView!.register(UICollectionViewCell.self, forCellWithReuseIdentifier: reuseIdentifier)

        // Do any additional setup after loading the view.
    }

    override func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of items
        return movieStore.allMovies.count
    }

    override func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "movieCell", for: indexPath) as! MovieCell
        
        let movie = movieStore.allMovies[indexPath.row]
        
        if (movie.title == "<Placeholder>" || movie.poster == "N/A") {
            // Configure the cell
            cell.movieImage.image = UIImage(named: "IMDb-1024")
            
        } else {
            // check the ImageStore to see if the image is available, if so, use it.
            if let imageToDisplay = imageStore.image(forKey: movie.poster) {
                cell.update(displaying: imageToDisplay)
            } else {
                // Otherwise, set up a URLSession data task with the URL, retrieve the data, and convert it to animage. And store it in the ImageStore.
                movieStore.fetchPoster(completion: {(posterImage) -> Void in
                    guard let _ = self.movieStore.allMovies.firstIndex(of: movie),
                        case let .success(image) = posterImage else {
                            return
                    }
                    
                    // When the request finisheds, find the current cell for this photo
                    self.imageStore.setImage(image, forKey: movie.poster)
                    if let imageToDisplay = self.imageStore.image(forKey: movie.poster) {
                        cell.update(displaying: imageToDisplay)
                    }
                }, url:  movie.poster)
            }
        }
        
        return cell
    }

    @IBAction func newMovie(_ sender: Any) {
        let movie = Movie()
        movieStore.allMovies.append(movie)
        
        let indexPath = IndexPath(row: movieStore.allMovies.count - 1, section: 0)
        collectionView.insertItems(at: [indexPath])
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        switch segue.identifier {
        case "showDetail":
            // Figure out which row was just tapped
            if let selectedIndexPath = collectionView.indexPathsForSelectedItems?.first {
                // Get the item associated with this row and pass it along
                let movie = movieStore.allMovies[selectedIndexPath.row]
                let destinationVC = segue.destination as! DetailViewController
                destinationVC.movie = movie
            }
        default:
            preconditionFailure("Unexpected segue identifier.")
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        collectionView.reloadSections(IndexSet(integersIn: 0...0))
    }
}
