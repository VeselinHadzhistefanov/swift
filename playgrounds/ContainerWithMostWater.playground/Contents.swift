import Foundation
// Goal: Design a set of functions that allow for finding the pair of indexes of numbers in a array of random numbers that for the biggest area between them from the base of the array (0) to the height of the less tall number in the array.

// Algorithm constrainets (for truth value of requirements)
// 1. The rectangle is formed between 2 numbers that would form the biggest area.
// 2. it has to be considered that the array contents can be biased towards higher values in the numbers (create a normalization function for all cases)
// 3. Choose a specific normalization function to implement.
// 4. brute form algorithm is allow to test the functions, but a fully fledged function has to be more efficint that a full brdth search

// Version 1
// 1. (Preparation) A vector of values of the chosen domain is created (the subject unit of measurement for creating possible values for accepting a configuration for a bucket (rectangle))
// 2. (Testability to allow refinement) Vector is kept relativelly small in the testing phase to maintain consistency among test cases in a sprint or a set of instances when the algorithm is refined (improved / modified to ensure it meets standards and test positive for all requirements.)
// 3. Edge cases are accounted for to manage small bugs and errors that are bound to occur.

// Variables needed to keep data compact and easy to manage and make reasonable adjustments where possible.
// 1 Array Values, 1 
var bucketHeights = [Int]()
let bucketStartValue = 10
let bucketSize = 10
let array_size = 15

for i in 0..<array_size {
    bucketHeights += [0]
}

func spreadValues(arr : [Int], initial : Int, max : Int) -> [Int]{
    var i = 0;
    var result = [Int]()
    arr.forEach{member in
        let value = Int.random(in: initial..<initial + max)
        result.append(value)
        i+=1
    }
    return result
}

bucketHeights = spreadValues(arr : bucketHeights, initial: bucketStartValue, max : bucketSize)
print(bucketHeights)

//func derivative_getApproach(min : Int, max : Int) -> Float {
//    
//}

//func isApproachable() -> Bool{
//    
//}

func getVector(v : Float , w : Float) -> Bool{
    // Assuming a jump, equal to exactly 1
    return abs(v - w) < 0.5
}
