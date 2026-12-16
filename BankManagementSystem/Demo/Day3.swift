//Error handling

//enum BankError:Error{
//    case invalidAccountNumbe
//    case invalidSufficientBalance
//    case accountNotFound
//}
//func withdraw() throws {
//    let balance = 50000.0
//    let amount = 800000.0
//    if amount > balance {
//        throw BankError.invalidSufficientBalance
//    }
//    print("Withdrawal successfull")
//}

//enum BankError:Error{
//    case invalidAmount
//    case invalidAccount
//    case invalidBalance
//    case invalidAccountNumber
//}
//func withdraw(balance:Double,amount:Double)throws{
//    if amount <= 0{
//        throw BankError.invalidAmount
//    }
//    if amount > balance {
//        throw BankError.invalidBalance
//    }
//    print("withdrawal successful")
//    print("Remaing balance : \(balance-amount)")
//    
//}
//func display(){
//    do{
//        try withdraw(balance: 10000, amount: 3000)
//    }
//    catch BankError.invalidAccount {
//        print("Invalid Account")
//    }
//    catch BankError.invalidAccountNumber
//    {
//        print("Invalid Account Number")
//    }
//    catch BankError.invalidBalance
//    {
//        print("Invalid Balance")
//    }
//    catch BankError.invalidAccount
//    {
//        print("Invalid Account")
//    }
//}


//struct Student{
//    var name:String
//    var marks:Int
//}
//let students=[Student(name: "Vijay", marks: 88),Student(name: "Pooja", marks: 89),Student(name: "Mahesh", marks: 77)]
//let sortStudne=students.sorted(by: {
//    $0.marks < $1.marks
//})
//func display() -> Void{
//    print(students)
//    print(sortStudne)
//}

//func display(){
//    for i in 1 ... 1 {
//        print("*")
//        print("**")
//        print("***")
//        print("****")
//        print("*****")
//        
//    }
//}

// Arrays

//func display(){
//    
//    var names = ["Vijay","Reddy","Pooja","Sravani","Dhoni","Dhanush"]
//    names.append("Kumar")
//    names.insert("Vighnesh",at: 3)
//    print(names.count)
//}

//Set

//func display(){
//    var numbers:Set<Int> = [1,2,3,4,5,6,7,8,8]
//    print(numbers )
//    numbers.insert(9)
//    print(numbers)
//    print(numbers.remove(22)!)
//}
//
//var map:[String:String] = [
//    "Name":"Vijay",
//    "Branch":"Data Science",
//    "Course":"IOS Development",
//    "City":"Marthahalli"
//]

//    var vijay:[String:Int] = [
//        "Maths":88,
//        "Social":89,
//        "Java":99
//    ]
//var pooja:[String:Int] = [
//    "Maths":100,
//    "Social":78,
//    "Java":99
//    ]
//
//    func display(){
//        
//        print(vijay)
//        print(pooja)
//    }


//struct Stu{
//    var subAndMarks:[String:Int]
//}
//let stu1=Stu(subAndMarks: "Vijay":88)


//struct Studnet{
//    var name:String
//    var subjects:[String:Int]
//}
//let Vijay=Studnet(name: "Vijay", subjects: ["Java":99])
//
//let pooja=Studnet(name: "Pooja", subjects: ["SQL":100])
//
//func display(students:[String:[String:Int]] {
//    
//}


//enum Subjects{
//    case java,Sql,Ios
//    
//}
//class Students{
//    
//}



// Varibles and and constatents

//class  Student{
//    let studentName:String="Vijay"
//    var age:Int=22
//    var collage:String="Chalapathi institute of technology"
//    var cgpa:Double=7.87
//    var studentIsgraduated:Bool=true
//}
//
//    let stu=Student()
//
//    func display(){
//        print("Student Name : \(stu.studentName)")
//        print("Age :\(stu.age)")
//        print("College Name : \(stu.collage)")
//        print("Cgpa :\(stu.cgpa)")
//}



//class MarksCalculator {
//    
//    var maths: String
//    var java: String
//    var swift: String
//    
//    let newMaths: Int?
//    let newJava: Int?
//    let newSwift: Int?
//    
//    init(maths: String, java: String, swift: String, newMaths: Int?, newJava: Int?, newSwift: Int?) {
//        self.maths = maths
//        self.java = java
//        self.swift = swift
//        self.newMaths = newMaths
//        self.newJava = newJava
//        self.newSwift = newSwift
//    }
//    
//    func average(){
//        guard let m = newMaths,
//              let j = newJava,
//              let s = newSwift else {
//            print("Invalid marks")
//            return
//        }
//        let ave = (m + j + s) / 3
//        let total = m+j+s
//        print("average :\(ave)")
//        print("Total : \(total)")
//    }
//}
//var mar = MarksCalculator(maths: "55", java: "55", swift: "66", newMaths: 33, newJava: 88, newSwift: 00)
////mar.average()
//



// Calculator


//struct Calculator {
//    var a:Int
//    var b:Int
//     
//    func addtion() -> Int {
//        return a+b
//    }
//    func subtrcation() -> Int{
//        return a-b
//    }
//    func mutliplication() -> Int{
//        return a*b
//    }
//    func division() -> Int {
//        return a*b
//    }
//}
//let cal=Calculator(a: 20, b: 30)
//func display(){
//    print(cal.addtion())
//    print(cal.division())
//    print(cal.mutliplication())
//    print(cal.division())
//}


//Grade Calculator

//struct StudentMarks {
//    var marks: Int
//
//    func display() {
//        if marks >= 90 && marks <= 100 {
//            print("A")
//        } else if marks >= 80 && marks < 90 {
//            print("B")
//        } else if marks >= 70 && marks < 80 {
//            print("C")
//        } else if marks >= 60 && marks < 70 {
//            print("D")
//        } else if marks >= 0 && marks < 60 {
//            print("Fail")
//        } else {
//            print("Invalid marks")
//        }
//    }
//}
//
//let stu = StudentMarks(marks: 99)



//Inhertence and upcasting and downcasting


//class Employee{
//    var name:String="Vijay"
//    var id:Int=99
//    func login(){
//        print("Employee loging")
//    }
////    init(name: String, id: Int) {
////        self.name = name
////        self.id = id
////    }
//}
//class Developer:Employee{
//    override func login() {
//        print("Developer can login ")
//    }
//    func develop(){
//        print("Developer can develop a project")
//    }
//}
//class Manager:Employee{
//    override func login() {
//        print("Manager can a team")
//    }
//    func manage(){
//        print("Manager can manages  team")
//    }
//}
//
//let developer=Developer()
//let emp:Employee=developer                //upcasting
//func display(){
////    emp.develop()
//    emp.login()
//    print(emp.name)
//}


