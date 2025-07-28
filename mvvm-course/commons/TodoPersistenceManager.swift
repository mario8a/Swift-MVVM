//
//  TodoPersistenceManager.swift
//  mvvm-course
//
//  Created by Mario Abraham Ochoa Tovar on 28/07/25.
//


import CoreData

final class TodoPersistenceManager {
    static let shared = TodoPersistenceManager()
    let container: NSPersistentContainer
    
    private init() {
        container = NSPersistentContainer(name: "ModelData")
        container.loadPersistentStores{ storeDescription, error in
            if let error = error {
                print("Error cargando datos: \(error)")
            } else {
                print("Carga de datos exitosa.")
            }
        }
    }
}
