//
//  MovieAPI.swift
//  IMDb
//
//  Created by Man Vu Minh on 2021-03-14.
//

import Foundation
import UIKit

enum EndPoint: String {
    case moviePoster = "https://www.omdbapi.com/?t=<user_input>&plot=full&apikey=mohawk"
}

enum PhotoError: Error {
    case imageCreationError
    case missingImageURL
}

struct MovieAPI {
    private static let baseURLString = "https://www.omdbapi.com"
    private static let apiKey = "mohawk"

    
    public static func moviePosterURL(title: String) -> URL {
        return fetchMovieURL(endPoint: .moviePoster, parameters: ["t": title])
    }
    
    private static func fetchMovieURL(endPoint: EndPoint, parameters: [String:String]?) -> URL {
        var components = URLComponents(string: baseURLString)!
        var queryItems = [URLQueryItem]()
        
        let baseParams = [
            "apikey": apiKey,
            "plot": "full"
        ]
        
        for (key, value) in baseParams {
            let item = URLQueryItem(name: key, value: value)
            queryItems.append(item)
        }
        
        if let additionalParameters = parameters {
            for (key, value) in additionalParameters {
                let item = URLQueryItem(name: key, value: value)
                queryItems.append(item)
            }
        }

        components.queryItems = queryItems
        return components.url!
    }
    
    static func movie(fromJSON data: Data) -> Result<Movie, Error> {
        do {
            let decoder = JSONDecoder()
            let movie = try decoder.decode(Movie.self, from: data)
            return .success(movie)
        } catch {
            return .failure(error)
        }
    }
}
