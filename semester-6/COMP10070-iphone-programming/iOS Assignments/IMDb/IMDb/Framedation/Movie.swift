//
//  Movie.swift
//  IMDb
//
//  Created by Man Vu Minh on 2021-03-14.
//

import Foundation

class Movie: Codable, Equatable {
    var title: String
    var year: String
    var plot: String
    var poster: String
    var imdbID: String
    
    enum CodingKeys: String, CodingKey {
        case title = "Title"
        case year = "Year"
        case plot = "Plot"
        case poster = "Poster"
        case imdbID = "imdbID"
    }
    
    init() {
        self.title = "<Placeholder>"
        self.year = ""
        self.plot = ""
        self.poster = ""
        self.imdbID = ""
    }
    
    static func ==(lhs: Movie, rhs: Movie) -> Bool {
        return lhs.title == rhs.title &&
            lhs.year == rhs.year &&
            lhs.plot == rhs.plot &&
            lhs.poster == rhs.poster &&
            lhs.imdbID == rhs.imdbID
    }
}
