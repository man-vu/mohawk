//
//  MovieStore.swift
//  IMDb
//
//  Created by Man Vu Minh on 2021-03-14.
//

import Foundation

import Foundation
import UIKit

class MovieStore {
    // Declare an array to hold movies.
    var allMovies = [Movie]()
    
    let movieArchiveURL: URL = {
        let documentDirectories = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
        let documentDirectory = documentDirectories.first!
        return documentDirectory.appendingPathComponent("movies.plist")
    }()
    
    let session: URLSession = {
        let config = URLSessionConfiguration.default
        return URLSession(configuration: config)
    }()

    init() {
        do {
            let data = try Data(contentsOf: movieArchiveURL)
            let unarchiver = PropertyListDecoder()
            let movies = try unarchiver.decode([Movie].self, from: data)
            allMovies = movies
        } catch {
            print("Error reading in saved movies: \(error)")
        }
        
        let notificationCenter = NotificationCenter.default
        notificationCenter.addObserver(self,
                                       selector: #selector(saveChanges),
                                       name: UIScene.didEnterBackgroundNotification,
                                       object: nil)
    }
    
    @discardableResult func create() -> Movie {
        let newMovie = Movie()
        
        allMovies.append(newMovie)
        
        return newMovie
    }
    
    func delete(movie: Movie) {
        let index = allMovies.firstIndex(of: movie)
        allMovies.remove(at: index!)
    }
    
    func move(from: Int, to: Int) {
        if (from != to) {
            let movedMovie = allMovies[from]
            
            allMovies.remove(at: from)
            
            allMovies.insert(movedMovie, at: to)
        }
    }
    
    @objc func saveChanges() -> Bool {
        print("Saving movies to: \(movieArchiveURL)")
        
        do {
            let encoder = PropertyListEncoder()
            let data = try encoder.encode(allMovies)
            try data.write(to: movieArchiveURL, options: [.atomic])
            print("Saved all of the movies")
            return true
        } catch let encodingError {
            print("Error encoding allMovies: \(encodingError)")
            return false
        }
    }
    
    public func fetchPoster(completion: @escaping (Result<UIImage, Error>) -> Void, url: String) {
        let posterURL = URL.init(string: url)!
        let request = URLRequest(url: posterURL)
        
        let task = session.dataTask(with: request) {
            (data, response, error) in
            
            let result = self.processImageRequest(data: data,
                                                  error: error)
            
            OperationQueue.main.addOperation {
                completion(result)
            }
        }
        task.resume()
    }
    
    private func processImageRequest(data: Data?,
                                     error: Error?) -> Result<UIImage, Error> {
        guard
            let imageData = data,
            let image = UIImage(data: imageData) else {
                // Cannot create an image
                if data == nil {
                    return .failure(error!)
                } else {
                    return .failure(PhotoError.imageCreationError)
                }
        }
        
        return .success(image)
    }
}
