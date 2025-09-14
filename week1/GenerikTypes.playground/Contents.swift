import Foundation
main()
 


protocol Stack {
    associatedtype ElementType
    var count: ElementType { get }
    mutating func push(_ element : ElementType)
    mutating func pop() -> ElementType?
    
}

struct IntStack: Stack {
    // this line can be removed and the compiler will read the line 17 and discover the type by it self
    typealias  ElementType = Int
    private var values = [Int]()
    
    mutating func pop() -> Int? {
        values.popLast()
    }

    var count: Int {
        return values.count
    }
    mutating func push(_ element: Int ) {
        values.append(element)
    }
}



func main( ) {
    var myStack = IntStack()
    myStack.push(12)
    myStack.push(11)
    myStack.push(13)
    print("\(myStack.pop())")
    print("\(myStack.pop())")
    print("\(myStack.pop())")
}
