import  UIKit 

struct MovieModel {
    let title: String
    let genre: MovieGenre
    private(set) var isFavorite: Bool
    
    func upDateFavorit(newValue: Bool)->MovieModel {
        MovieModel(title: title, genre: genre, isFavorite: newValue)
    }
    
    mutating func  updataFavoriteStatus(newValue: Bool){
        isFavorite = newValue
    }


}

enum MovieGenre{
    case comdey, action, horror
}


class ManagerMovie{
    private(set) var movie1 = MovieModel(title: "Neng Macha", genre: .comdey, isFavorite: false)
        
    func updataMovie1Favorite(newValue: Bool) {
        movie1.updataFavoriteStatus(newValue: newValue)
    }

    
}


let manager = ManagerMovie()

manager.updataMovie1Favorite(newValue: false)


print(manager.movie1)

//class MovieManage{
//    let movie1 = MovieModel(title: "Avatar", genre: .action, isFavorite: false)
//    var movie2 = MovieModel(title: "Nesat Kro Peu", genre: .horror, isFavorite: false)
//}
//
//let manager = MovieManage.self
//let m1 = MovieManage()
//m1.movie2.updataFavoriteStatus(newValue: true)
//
//
//print(m1.movie2)




