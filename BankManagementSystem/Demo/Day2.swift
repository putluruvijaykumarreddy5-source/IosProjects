//=======  Protocols ====================



//Protocol with struct implementation

//protocol Employee{
//    var name:String{get}
//    func display()
//}
//struct developer:Employee{
//    var name: String
//    func display(){
//        print("\(name) is writting Swift code")
//    }
//}
//let deve=developer(name: "Vijay")


//Protocol with class provide implemenattion

//protocol Payable{
//    var amount:Double{
//        get
//    }
//    func pay()->Bool
//}
//class UpiPayment:Payable{
//    var amount: Double
//    let upiId:String
//    init(amount: Double, upiId: String) {
//        self.amount = amount
//        self.upiId = upiId
//    }
//    func pay() -> Bool {
//        print("Paying \(amount) using \(upiId)")
//        return true
//    }
//}
//
//let paymentMethod=UpiPayment(amount:500,upiId:"Vijay@bank")
//func display(){
//    paymentMethod.pay()
//}



// Protocols with prioperties

//protocol Person{
//    var name:String{
//        get
//    }
//    var age:Int{
//        get set
//    }
//}
//class Student:Person{
//    var name:String
//    var age:Int
//    
//    init(name: String, age: Int) {
//        self.name = name
//        self.age = age
//    }
//}
//let stu=Student(name: "Vijay", age: 22)
//func display()->Void{
//    print(stu.name)
//    print(stu.age)
//}


//Protocols with multiple methods



//protocol BankOperations{
//    func deposit(amount:Double)
//    func withdraw(amount:Double)
//    func checkBalance()
//}
//class BankAccount:BankOperations{
//    var balance:Double=50000
//    func deposit(amount:Double){
//         balance+=amount
//    }
//     
//    func checkBalance() {
//        print("balance: \(balance)")
//    }
//    func withdraw(amount: Double) {
//        balance-=amount
//    }
//    
//}
//let account=BankAccount()
//func display(){
//    account.deposit(amount: 5000)
//    account.withdraw(amount: 2000)
//    account.checkBalance()
//}



//Protocol inhertience

//protocol Person{
//    func displayName()
//}
//protocol Student:Person{
//    func work()
//}
//class Developer:Student{
//    func displayName() {
//        print("Vijay")
//    }
//    func work() {
//        print("Studnet")
//    }
//}
//let stu=Developer()
//


// ======== Extensions ==============

//struct Student{
//    var name:String
//    var age:Int
//}
//extension Student{
//    func displayDetails(){
//        print("Name : \(name)")
//        print("Age : \(age)")
//    }
//}
//func display(){
//    let stu=Student(name: "Vijay", age: 22)
//    stu.displayDetails()
//    
//}


//Protocolas extensions

//protocol Animal{
//    func eat()
//}
//extension Animal{
//    func sound(){
//        print("Cat can make a meow Sound")
//    }
//}
//struct Dog:Animal{
//    func eat() {
//        print("animal can eat")
//    }
//}
//let dog=Dog()
//func display(){
//    dog.sound()
//    dog.eat()
//}


//======== Closure ===========

//let greet={
//    print("Hello World! ")
//}




//let addition={
//    (a:Int,b:Int)->Int in
//    return a+b
//}
//let result=addition(10,20)
//func display(){
//    print(result)
//}

//Fuction vs closures

//func multiply(a:Int,b:Int)->Int{
//    return a+b;
//}
//let multi={
//    (a:Int,b:Int)->Int in
//    return a*b
//}
//func display(){
//    print(multiply(a: 5, b: 3))
//    print(multi(5,6))
//}




// even number by using filter method

//let arrs=[1,2,3,4,5,6,7,8,9,10]
//let even=arrs.filter{
//    $0 % 2==0
//}
//func display(){
//    print(even)
//}


//odd number by using a filter method

//let arrs=[1,2,3,4,5,6,7,8,9,10]
//let odd=arrs.filter{
//    $0 % 2 != 0
//}
//func display(){
//    print(odd)
//}


//doubled number by using map method

//let arrs=[1,2,3,4,5]
//let sq=arrs.map{
//    $0 * 2
//}
//func display(){
//    print(sq)
//}



//values semantics and refeence semantics

//struct student{
//    var marks:Int=0
//}
//var stu=student()
//var stu2=stu
//func display(){
//    stu2.marks=100
//    print(stu.marks)
//    print(stu2.marks)
//}


//class student{
//    var value=0
//}
//var left=student()
//var  right=left
//
//func display(){
//    right.value=6
//    print(left.value)
//    print(right.value)
//}




