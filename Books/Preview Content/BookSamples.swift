
import Foundation

extension Book {
    
    static let lastWeek = Calendar.current.date(
        byAdding: .day,
        value: -7,
        to: Date.now
    )!
    
    static let lastMonth = Calendar.current.date(
        byAdding: .month,
        value: -1,
        to: Date.now
    )!
    
    static var sampleBooks: [Book] { [
        Book(
            title: "Pride and Prejudice",
            author: "Jane Austen",
            dateAdded: lastWeek,
            dateStarted: Date.now,
            synopsis: "A classic novel about the complexities of love and marriage in Regency-era England, focusing on the Bennet family.",
            rating: 5,
            status: .inProgress,
            recommendedBy: "J Doe"
        ),
        Book(
            title: "1984",
            author: "George Orwell",
            dateAdded: lastMonth,
            dateStarted: Date.now,
            dateCompleted: lastMonth,
            synopsis: "A dystopian novel about a totalitarian regime that uses surveillance and censorship to maintain power, exploring themes of oppression and individuality.",
            rating: 2,
            status: .onShelf,
            recommendedBy: "Central Perkins"
        ),
        Book(
            title: "The Great Gatsby",
            author: "Scott Fitzgerald",
            dateAdded: lastMonth,
            dateStarted: lastWeek,
            dateCompleted: Date.now,
            synopsis: "Set in the Jazz Age, this novel tells the story of Jay Gatsby's obsessive pursuit of his lost love, Daisy Buchanan, against the backdrop of excess and betrayal.",
            rating: 5,
            status: .completed,
            recommendedBy: "Fitzgerald"
        ),
        Book(
            title: "To Kill a Mockingbird",
            author: "Harper Lee",
            dateAdded: lastMonth,
            dateStarted: Date.now,
            synopsis: "A young girl, Scout Finch, learns about racial injustice, morality, and human compassion as her father, a lawyer, defends an innocent black man accused of rape in the American South.",
            status: .inProgress,
            recommendedBy: "S. Fitzgerald"
        ),
        Book(
            title: "Moby Dick",
            author: "Herman Melville",
            dateAdded: lastMonth,
            dateStarted: lastWeek,
            dateCompleted: Date.now,
            synopsis: "The story of Captain Ahab's obsessive quest for revenge against Moby Dick, a giant white whale that took his leg, exploring themes of fate, obsession, and the sea.",
            rating: 4,
            status: .completed,
            recommendedBy: "S.F."
        )
    ] }
}
