import UIKit

//1. Создайте два массива. Первый от 0 до 14, второй от 14 до 30. Объедините их в один
//массив.

var numbersOne = Array(0...14)
var numbersTwo = Array(14...30)

numbersOne += numbersTwo

print(numbersOne)

//2. Создать функцию, которая принимает массив int. Возвести все Int в квадрат.
//Возвратить новый массив.

func arraySquare(array: [Int]) -> [Int] {
    var newArray = [Int]()
    for element in array {
        newArray.append(element * element)
        print(newArray)
        
    }
    return newArray
}

arraySquare(array: [3, 2, 5])

//3. Создать функцию, которая принимает массив int. Возвратить новый массив с только
//четными элементами.

func findEvenNumbers(numbers: [Int]) -> [Int] {
    var evenNumbers = [Int]()
    
    for i in numbers {
        if i % 2 != 1 {
            evenNumbers.append(i)
            print(evenNumbers)
        }
    }
    return evenNumbers
}

findEvenNumbers(numbers: [3, 8, 9])


//1. Создайте кортеж с информацией о книге: название, автор, год издания.
//Напишите функцию, принимающую такой кортеж и выводящую красиво оформленную строку:
//“Книга ‘Название’ автора Автор, издана в Год.”

let book = (bookTitle: "Treasure island", autor: "Robert Louis Stevenson", yearOfPublication: 1881)

func infoAboutBook(title: String, autor: String, year: Int)  {
    print("Title book is \(title), autor is \(autor), year of publication is \(year)")
}

infoAboutBook(title: "Treasure island", autor: "Robert Louis Stevenson", year: 1881)

//2. Создайте массив из 5 ваших любимых фильмов.

var myFavoriteMovies: [String] = ["Interstellar", "Seven", "The Shawshank Redemption", "Seven Pounds", "Green mile "]

//Добавьте ещё один фильм.
//
//Удалите первый фильм из массива.

myFavoriteMovies.append("Inception")
print(myFavoriteMovies)

myFavoriteMovies.remove(at: 0)
print(myFavoriteMovies)

//Напечатайте список фильмов с номерами, начиная с 1:
//1. Название фильма

for (index, title) in myFavoriteMovies.enumerated() {
    print("\(index + 1) title is \(title)")
}


//3. Создайте словарь, где ключ — это название страны, а значение — её столица.

var infoAboutContries: [String: String] = ["Belarus": "Minsk", "Poland": "Warsaw", "Germany": "Berlin"]

//
//Добавьте в словарь минимум 3 страны.

infoAboutContries.updateValue("Portugal", forKey: "Lisboa")
infoAboutContries.updateValue("Italy", forKey: "Poma")
infoAboutContries.updateValue("Peru", forKey: "Lima")
print(infoAboutContries)

//Реализуйте функцию, которая принимает страну и возвращает строку:
//“Столица страны — [столица]”,
//или сообщение: “Информация о стране не найдена.”


func getCapital(key: String) -> String {
    var countryCapitals: [String: String] = ["Portugal": "Lisboa", "Poland": "Warsaw", "Germany": "Berlin"]

    if let capital = countryCapitals[key] {
        return "The capital is \(key) — \(capital)"
    } else {
        return "Country information not found"
    }
}
let result = getCapital(key: "Portugal")
print(result)

//4. Создайте два множества:
//любимые фрукты
//фрукты, которые есть дома
//Найдите пересечение (что из любимого есть дома).
//Найдите разницу (какие любимые фрукты отсутствуют дома).

var favoriteFruits: Set<String> = ["kivi", "banan","orange", "apple" ]
var fruitsInMyHome: Set<String> = ["banan", "apple", "mango"]

print(favoriteFruits.intersection(fruitsInMyHome))

print("i don't have - \(favoriteFruits.subtracting(fruitsInMyHome)) in my home")

////5. Реализуйте функцию areEqual<T: Equatable>(_ a: T, _ b: T) -> Bool, которая возвращает true, если два значения равны.
//Проверьте эту функцию с Int, String и Bool.

func areEqual<T: Equatable>(_ firstValue: T, _ secondValue: T) -> Bool {
    if firstValue == secondValue {
        return true
    } else {
        return false
    }
}

areEqual(1, 1)
areEqual("first", "second")
areEqual(true, true)

//+ проверить как работают системные функции высшего порядка со словарями и сетами(map, filter, sort)

var footballTeam = ["1 Goalkiper": "2 Buffon", "3 Defender": "Ramos", "Midfielder":"Kross"]
var sorted = footballTeam.sorted{ $0.value > $1.value}
sorted
var map = footballTeam.map{$0.value.uppercased()}
map
var filter = footballTeam.filter{$0.key.hasPrefix("1")}
filter

var numbers: Set <Int> = [5, 9, 8 , 7]

var sortedNumbers = numbers.sorted{$0 > $1}
var mapNumbers = numbers.map{$0 * 2}
var filterNumbers = numbers.filter{$0 % 2 == 1}
print(filterNumbers)
