
import SwiftUI
import SwiftData

@main
struct BooksApp: App {
    let container: ModelContainer
    var body: some Scene {
        WindowGroup {
            BookListView()
        }
        .modelContainer(container)
    }
    
    init() {
        let schema = Schema([Book.self])
        let config = ModelConfiguration("books", schema: schema)
        do {
            container = try  ModelContainer(for: schema, configurations: config)
        } catch {
            fatalError("Could not configure the container: \(error)")
        }
        print(URL.applicationSupportDirectory.path(percentEncoded: false))
        
//        let config = ModelConfiguration(url: URL.documentsDirectory.appending(path: "Books.sqlite"))
//        do {
//            container = try  ModelContainer(for: Book.self, configurations: config)
//        } catch {
//            fatalError("Could not configure the container: \(error)")
//        }
//        print(URL.documentsDirectory.path())
    }
}

