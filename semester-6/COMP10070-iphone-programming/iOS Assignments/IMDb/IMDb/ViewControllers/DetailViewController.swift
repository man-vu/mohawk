//
//  DetailViewController.swift
//  IMDb
//
//  Created by Man Vu Minh on 2021-03-14.
//

//I, Man Vu, student number 000801665, certify that this material is my original work.
//No other person's work has been used without due acknowledgement and I have not made mywork available to anyone else.

import UIKit

class DetailViewController: UIViewController, UITextFieldDelegate {
    @IBOutlet weak var titleTextField: UITextField!
    @IBOutlet weak var yearLabel: UILabel!
    @IBOutlet weak var IDLabel: UILabel!
    @IBOutlet weak var plotTextView: UITextView!
    var poster: String!
    
    var movie: Movie! {
        didSet {
            navigationItem.title = movie.title
        }
    }
    
    
    var movieStore: MovieStore!
    
    private let session: URLSession = {
        let config = URLSessionConfiguration.default
        return URLSession(configuration: config)
    }()

    
    @IBAction func searchMovie(_ sender: Any) {
        if let title = titleTextField.text, title != "" {
            fetchRequestMovie(completion: {(movieResult) in
                switch movieResult {
                case let .success(movie):
                    self.poster = movie.poster
                    self.titleTextField.text = movie.title
                    self.yearLabel.text = movie.year
                    self.IDLabel.text = movie.imdbID
                    self.plotTextView.text = movie.plot
                    
                case let .failure(error):
                    print("Error: \(error)")
                    self.yearLabel.text = "Not found"
                    self.plotTextView.text = ""
                    self.IDLabel.text = ""
                }
            }, title: title)
        } else {
            self.yearLabel.text = "Not found"
            self.plotTextView.text = ""
            self.IDLabel.text = ""
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        plotTextView.isScrollEnabled = true
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        if let movie = movie {
            // If the movie's title is <Placeholder>, set the navigation title to New Movie.
            if (movie.title == "<Placeholder>") {
                navigationItem.title = "New Movie"
            } else {
                titleTextField.text = movie.title
                yearLabel.text = movie.year
                IDLabel.text = movie.imdbID
                plotTextView.text = movie.plot
                poster = movie.poster
            }
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        if yearLabel.text != "" && yearLabel.text != "Not found" {
            movie.title = titleTextField.text ?? "<Placeholder>"
            movie.plot = plotTextView.text
            movie.year = yearLabel.text ?? ""
            movie.imdbID = IDLabel.text ?? ""
            movie.poster = poster
        }
    }
    
    func fetchRequestMovie(completion: @escaping (Result<Movie, Error>) -> Void, title: String) {
        let url = MovieAPI.moviePosterURL(title: title.replacingOccurrences(of: " ", with: "+"))
        let request = URLRequest(url: url)
        
        // Using a URLSession, build a data task that will return JSON.
        let task = session.dataTask(with: request) {
            (data, response, error) in if let jsonData = data {
                if let jsonString = String(data: jsonData, encoding: .utf8) {
                    let obj = MovieAPI.movie(fromJSON: jsonData)
                    print(jsonString)
                    
                    OperationQueue.main.addOperation {
                         completion(obj)
                    }
                    
                } else if let requestError = error {
                    print("Error fetching interesting photos: \(requestError)")
                    
                } else  {
                    print("Unexpected error with the request")
                }
            }
        }
        task.resume()
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
