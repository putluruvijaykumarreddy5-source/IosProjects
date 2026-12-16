//Variables and Consonents

//class Student{
//    let name:String="Vijay"
//    var age:Int=22
//    let colleage:String="Chalapathi institute of technology"
//    var cgpa:Double=7.87
//}
//var student=Student()
//func display(){
//    print("========== Student Information  =======")
//    print(student.name)
//    print(student.age)
//    print(student.cgpa)
//    print(student.colleage)
//}


//Calculator


//struct Calculator{
//    var a:Int=10
//    var b:Int=20
//    func add(){
//        var addition=a+b;
//        print("Addition : \(addition)")
//    }
//    func sub(){
//        var Subtraction:Int=a-b
//        print("Subtarction : \(Subtraction)")
//    }
//    func multi(){
//        var mutliplication=a*b
//        print("Multiplication : \(mutliplication)")
//    }
//    func division(){
//        var division=a/b
//        print("Diviosion : \(division)")
//    }
//}
//
//var cal=Calculator()
//func display(){
//    print("First Number : \(cal.a)")
//    print("Second Number : \(cal.b)")
//    cal.add()
//    cal.sub()
//    cal.multi()
//    cal.division()
//}




//Employee Salaaries calculation

//
//class Employee{
//    let name:String = "Vijay"
//    var basicSalary:Double=30000
//    func hra(){
//        var hraa=basicSalary*20/100
//        print("HRA : \(hraa)")
//    }
//    func da(){
//        var Da=basicSalary*10/100
//        print("DA : \(Da)")
//    }
//    func grossSal(){
//        var res=basicSalary+hra()+da()
//    }
//    
//}


//==========Options ======================


//class Student{
//    let studentName:String="Vijay"
//    var nickName:String?="Chinnu"
//    func display(){
//        if let actualNickname=nickName{
//            print("Student Name: \(studentName)")
//            print("Nickname : \(actualNickname)")
//        }
//        else{
//            print("No NickNmae Not Availabe")
//        }
//    }
//}


// Problem User Profile

//class User{
//    var name:String?="Vijay"
//    var age:Int?=22
//    var email:String?="Vijay@gmail.com"
//    func display() {
//       if let newName=name,
//        let newAge=age,
//        let newEmail=email
//        {
//            print("User name : \(newName)")
//            print("Age : \(newAge)")
//            print("Email : \(newEmail)")
//            
//        }
//        else{
//            print("User details are not availble")
//        }
//    }
//}



//Mobile Recharge

//class MobileRecharge{
//    var mobileNumber:String?="9390332901"
//    var rechargeAmount:Double?=325
//    var validity:Int?=28
//    
//    func display(){
//        print("Mobile Number : \(mobileNumber ?? <#default value#>)")
//        print("Recharge Amount : \(rechargeAmount, default: <#default value#>)")
//        print("Validitiy : \(validity)")
//        rechargeAmount=nil
//        var __:String=mobileNumber ?? "Not Availbale Number"
//        
//        var newAge:Double=rechargeAmount ?? 0.0
//        
//        
//        
//        print("After updateing :")
//        if let charge=rechargeAmount{
//            print("Recharge Amount: \(rechargeAmount)")
//        }
//        else{
//            print(" Recharge Amount : 0.0")
//        }
//        
//    }
//}



//============== Struuct ================


//struct Stduent{
//    var name:String
//    var age:Int
//    func display(){
//        print("Name : \(name)")
//        print("Age : \(age)")
//    }
//}
//let student=Stduent(name:"Vijay",age:22)



//struct Student{
//    var name:String
//    var marks:Int
//    
//    func result()->String{
//        marks>=40 ? "Pass" : "Fail"
//    }
//}
//var first=Student(name: "vijay", marks: 88)
//var second=first
//
//func display(){
//    
//    second.name="Pooja"
//    print(first)
//    print(first.name)
//    print(second.name)
//    print(second.marks)
//}



//Struct with inintilizer

//struct Stduent{
//    var name:String
//    var age:Int
//    init(name: String, age: Int) {
//        self.name = name
//        self.age = age
//    }
//    func display(){
//        let student=Stduent(name: "Vijay", age: 98)
//        print(student.age)
//
//    }
//}



//======Class=========

//class BankAccount{
//    let holder:String
//    var balance:Double
//    
//    init(holder: String, balance: Double) {
//        self.holder = holder
//        self.balance = balance
//    }
//    func deposit(_ amount:Double){
//        guard amount > 0
//                else{
//            return
//        }
//        balance +=amount
//    }
//}
//
//func display(){
//    let accountA=BankAccount(holder: "vijay", balance: 50000)
//    let accountB=accountA
//    accountB.deposit(2000)
//    print(accountA.balance)
//}


// ========== Enum  ============
//enum TrafficLight{
//    case red
//    case yellow
//    case green
//}
//func display(){
//    let t=TrafficLight.green
//    print(t)
//}

//Days of the Week

//enum Day{
//    case Monday
//    case Tuesday
//    case Wendsday
//    case Thursday
//    case Friday
//    case Satursday
//    case Sunday
//}
//
//let day=Day.Friday
//
//func display(){
//    switch day{
//    case .Monday:
//        print("Monady")
//    case .Tuesday:
//        print("Tuseday")
//    case .Wendsday:
//        print("Wendsday")
//    case .Thursday:
//        print("Thursday")
//    case .Friday:
//        print("thursday")
//    case .Satursday:
//        print("Satursday")
//    case .Sunday:
//        print("Sunday")
//    }
//    
//}
