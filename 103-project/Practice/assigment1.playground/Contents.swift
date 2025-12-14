// ------------ Assignment 1 ------------

// List of student names
var studentNames: [String] = ["John", "Jane", "Bob", "Alice", "Charlie"]

// Dictionary with student grades
var studentGrades: [String: [Double]] = [
    "John": [85.0, 90.0, 78.0],
    "Jane": [92.0, 88.0, 95.0],
    "Bob": [78.0, 82.0, 89.0],
    "Alice": [88.0, 91.0, 85.0],
    "Charlie": [95.0, 80.0, 87.0]
]

// Function to calculate average for a student
// MainActor // this is to fix an error of isolation
@MainActor
func studentAverage(_ studentName: String) -> Double {
    guard let grades = studentGrades[studentName] else {return 0.0}
    
    let sum = grades.reduce(0, +)
    return sum / Double(grades.count)
}

// Print individual averages
for name in studentNames {
    let average = studentAverage(name)
    print("\(name): \(String(format: "%.2f", average))")
}
