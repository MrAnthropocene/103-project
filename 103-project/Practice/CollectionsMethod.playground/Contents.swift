import UIKit

// ----------CREATE----------
var friutsArray: [String] = ["apple", "banana", "orange"]
var friutsSet: Set<String> = ["apple", "banana", "orange"]
var friutsDictionary: [String: String] = [
    "red": "apple",
    "yellow": "banana",
    "orange": "orange"
]

print("Array:", friutsArray)
print("Set:", friutsSet)
print("Dictionary:", friutsDictionary)

// ------1. Add Elements------
/// Array
friutsArray.append("mango")

/// Set
friutsSet.insert("mango")

/// Dictionary
friutsDictionary["green"] = "mango"

print("\n --------ADD ELEMENT--------")
print("Array:", friutsArray)
print("Set:", friutsSet)
print("Dictionary:", friutsDictionary)

// ------1. remove Elements------
/// Array
friutsArray.remove(at: 2)

/// Set
friutsSet.remove("orange")

/// Dictionary
friutsDictionary.removeValue(forKey: "orange")

print("\n --------REMOVE ELEMENT--------")
print("Array:", friutsArray)
print("Set:", friutsSet)
print("Dictionary:", friutsDictionary)

//3 Search / Check Elements

//Array
print("The fruit in postion 1 is: ", friutsArray[1])
print("Array contains 'Apple'?: ", friutsArray.contains("apple"))

//set

print("Sets contains apple?",friutsSet.contains("apple"))
print("Dictionary: ",friutsDictionary.values.contains("apple"))

//4 iterate a collection
print("\nArray")
for name in friutsArray{
    print(name)
}
//DIctionary
print("\nDictionary")
for (color, fruit) in friutsDictionary{
    print("\(color), \(fruit)")
}

//Sorting
print("\nSorting")
print("Array sorted: ", friutsArray.sorted(by: <))

//Key
let sortedKey = friutsDictionary.sorted{$0.key < $1.key}
print("\nKeys of Dictionary: ",sortedKey)

