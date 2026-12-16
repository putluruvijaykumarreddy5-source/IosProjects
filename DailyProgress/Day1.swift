//let reader="Vijay"
//var pagesRead=12
//pagesRead+=7
//let dailyGoal=25
//let goalMet=pagesRead>=dailyGoal
//
//print("Reader:\(reader)")
//print("Pages today:\(pagesRead)")
//print("Goal met:\(goalMet)")
//
//




//Lab 2===================



//let rawRating:String?="7"
//if let text=rawRating,let rating=Int(text){
//    print("Rating: \(rating)")
//}
//else{
//    print("Rating is missing or invalid")
//}
//let fallback=rawRating ?? "No rating"
//print(fallback)


//Lab 3

//struct Progress{
//    var chapters=0
//    var pages=0
//}
//var first=Progress()
//var second=first
//second.pages=10
//second.chapters=5
//print(first.pages,second.pages)
//print(first.chapters,second.chapters)
//class Session{
//    var pages=0
//}
//let a=Session()
//let b=a
//b.pages=10;
//print(a.pages,b.pages)
//print(a===b)





//struct Student{
//    var name:String
//    var marks:Int
//    
//    func result()->String{
//        marks>=40 ? "Pass" : "Fail"
//    }
//}
//    var vijay=Student(name:"vijay reddy",marks: 55)
//print("Student Name: \(vijay.name)")
//print("Student Marks: \(vijay.marks)")
//print("Result : \(vijay.result())")
//var reddy=Student(name: "Pooja", marks: 99)




//Guard keyword

//class BankAccount{
//    let holder:String
//    var balance:Double
//    
//    init(holder:String,balance:Double){
//        self.holder=holder
//        self.balance=balance
//    }
//    func desposit(_amount:Double){
//        guard _amount>0 else{
//            return
//        }
//        
//    }
//}
//    
//    var vijay=BankAccount(holder: "Reddy", balance: 8800.00)
//print(vijay.holder)
//print(vijay.balance)
//



// Lab 04===================================


//protocol Summarizable{
//    var summary:String{
//        get
//    }
//}
//    enum ReadingState{
//        case planned
//        case reading(page:Int)
//        case finished
//    }
//struct Book:Summarizable{
//    let little:String
//    let state:ReadingState
//    var summary: String{
//        "\(little):\(state)"
//    }
//}
//let book=Book(little:"Dune",state:.reading(page: 55))
//print(book.summary)
//
//


//
//protocol Summarizable{
//    var summary:String{
//        get
//    }
//}
//    struct Book {
//        let title:String
//        var summary:String{
//            "Book:\(title)"
//        }
//}



//Closuress

let names=["Vijayyyyy","Pooja","Reddyy"]
let sorted=names.sorted{
    left,right in left.count<right.count
}
print(sorted)


let naames=["Vijayyy","pooja","Jagan mohan Reddy"]
let result=naames.sorted()
print(result)



let message = {
    print("hey hi")
}



message()
