//
//  Persistence.swift
//  movies
//
//  Created by dawood on 24/12/2024.
//

import CoreData

class MoviePersistence {
    static let shared = MoviePersistence()

    let persistentContainer: NSPersistentContainer

    private init() {
        persistentContainer = NSPersistentContainer(name: "movies")
        persistentContainer.loadPersistentStores { _, error in
            if let error = error {
                print("Failed to load Core Data stack: \(error)")
            }
        }
    }

    var context: NSManagedObjectContext {
        persistentContainer.viewContext
    }

    func saveMovie(movie: Movies) {
        let newItem = Movie(context: context)
        newItem.id = movie.id
        newItem.title = movie.title
        newItem.year = movie.year
        newItem.type = movie.type?.rawValue
        newItem.poster = movie.poster

        do {
            try context.save()
            print("Item saved!")
        } catch {
            print("Failed to save item: \(error)")
        }
    }
    
    func removeMovie(movie: Movies) {
        guard let id = movie.id else {return}
        let fetchRequest: NSFetchRequest<Movie> = Movie.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %@", id as CVarArg)

            do {
                let items = try context.fetch(fetchRequest)
                for itemToDelete in items {
                    context.delete(itemToDelete)
                    try context.save()
                    print("Item deleted successfully")
                }
            } catch {
                print("Failed to delete item: \(error)")
            }
    }

    // Fetch the list of items
    func fetchItems() -> [Movies] {
        let fetchRequest: NSFetchRequest<Movie> = Movie.fetchRequest()
        
        do {
            let data = try context.fetch(fetchRequest)
            return data.compactMap({ movie in
                return Movies(id: movie.id,
                              title: movie.title,
                              year: movie.year,
                              type: ContentType(rawValue: movie.type ?? ""),
                              poster: movie.poster,
                              isFavorite: true)
            })
        } catch {
            print("Failed to fetch items: \(error)")
            return []
        }
    }
}
