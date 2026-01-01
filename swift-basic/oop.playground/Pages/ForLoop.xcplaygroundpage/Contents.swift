
import Foundation

for _ in 1...5{
    print("I love you")
}


for x in 1...5{
    print(x)
}


var arrayName = ["Dul","Vann", "Seyha", "Gam"]
var arrayIemt: [String] = []

for name in arrayName{
    print(name)
    if name == "Dul"{
        arrayIemt.append(name)
    }
}

print(arrayIemt)


struct LessonModel {
    let title: String
    let isFavorite: Bool
}

let allLesson = [
    LessonModel(title: "lesson1", isFavorite: true),
    LessonModel(title: "lesson2", isFavorite: false),
    LessonModel(title: "lesson3", isFavorite: false),
    LessonModel(title: "lesson4", isFavorite: true)
] 

var lessonFavorite: [LessonModel] = []

for lesson in allLesson{
    if  lesson.isFavorite {
        lessonFavorite.append(lesson)
    }

}

print(lessonFavorite)



for (index, lesson ) in allLesson.enumerated(){
    if index == 1 {
//        break
        continue
    }
    print("Index: \(index) || lesson \(lesson.title)")
}


for i in 1...10{
   if i % 2 != 0{
       continue
   }
    print(i)
}




