
import Foundation


struct MovieModel {
    let title: String
    let genre: MovieGenre
    let isFavorite: Bool
    
    func upDateFavorit(newValue: Bool)->MovieModel {
        MovieModel(title: title, genre: genre, isFavorite: newValue)
    }
}

enum MovieGenre{
    case comdey, action, horror
}


class MovieManage{
    let movie1 = MovieModel(title: "Avatar", genre: .action, isFavorite: false)
    let movie2 = MovieModel(title: "Nesat Kro Peu", genre: .horror, isFavorite: false)
}



let manage = MovieManage()
print(manage.movie2.upDateFavorit(newValue: true))
print(manage.movie1)
