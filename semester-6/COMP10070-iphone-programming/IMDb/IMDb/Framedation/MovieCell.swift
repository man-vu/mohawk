//
//  MovieCell.swift
//  IMDb
//
//  Created by Man Vu Minh on 2021-03-14.
//

import UIKit

class MovieCell: UICollectionViewCell {
    @IBOutlet weak var movieImage: UIImageView!
    
    func update(displaying image: UIImage?) {
        if let imageToDisplay = image {
            movieImage.image = imageToDisplay
        } else {
            movieImage.image = nil
        }
    }
}
