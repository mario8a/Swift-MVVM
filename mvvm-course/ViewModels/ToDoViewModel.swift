//
//  ToDoViewModel.swift
//  mvvm-course
//
//  Created by Mario Abraham Ochoa Tovar on 28/07/25.
//


import Foundation
import CoreData
import Combine // Para datos reactivos

public final class ToDoViewModel: ObservableObject {
    @Published private(set) var todos: [TodoEntity] = [] // Published hara que cualquier cambio realizado actualize a las vistas conectadas
    var cancellables = Set<AnyCancellable>()
    private var storeContainer: NSPersistentContainer {
        return TodoPersistenceManager.shared.container
    }
    init() {
        fetchToDos()
    }
    
    private func fetchToDos() {
        do {
            let request: NSFetchRequest<TodoEntity> = TodoEntity.fetchRequest()
            let sortDescriptor = NSSortDescriptor(key: "date", ascending: true)
            request.sortDescriptors = [sortDescriptor]
            request.returnsObjectsAsFaults = false
            todos = try storeContainer.viewContext.fetch(request)
        } catch {
            print("Error al recuperar Todos: ")
        }
    }
    
    private func saveData() {
        do {
            try storeContainer.viewContext.save()
            fetchToDos()
        } catch {
            print("Error guardando datos \(error)")
        }
    }
    
    private func getToDoIndex(_ todo: TodoEntity)-> Int? {
        guard
            let index = todos.firstIndex(where: {$0.id == todo.id})
        else {return nil}
        
        return index
    }
    
    public func validateInput(ofText text: String) -> Bool {
        guard
            text.trimmingCharacters(in: .whitespaces).count > 2
        else {
            return false
        }
        
        return true
    }
    
    public func addToDo(withTitle title: String, note: String, date: Date) {
        let newTodo = TodoEntity(context: storeContainer.viewContext) // Apunta al almacenamiento local
        newTodo.id = UUID().uuidString
        newTodo.title = title
        newTodo.note = note
        newTodo.date = date
        newTodo.isComplete = false
        newTodo.isArchive = false
        saveData()
    }
    
    public func updateTodo(_ todo: TodoEntity, withNewTitle title: String, note: String, date: Date) {
        guard
            let index = getToDoIndex(todo)
        else { return }
        todos[index].title = title
        todos[index].note = note
        todos[index].date = date
        
        saveData()
    }
    
    public func updateToDoStatus(_ todo: TodoEntity){
        guard
            let index = getToDoIndex(todo)
        else {return}
        
        todos[index].isComplete.toggle()
        
        saveData()
    }
    
    public func deleteToDo(_ todo: TodoEntity){
        guard
            let index = todos.firstIndex(of: todo)
        else {return}
        
        let todoToRemove = todos[index]
        storeContainer.viewContext.delete(todoToRemove)
        saveData()
    }
    
    public func archiveToDo(_ todo: TodoEntity){
        guard
            let index = getToDoIndex(todo)
        else {return}
        todos[index].isArchive = true
        saveData()
    }
    
    public func unArchiveToDo(_ todo: TodoEntity){
        guard
            let index = todos.firstIndex(of: todo)
        else {return}
        todos[index].isArchive = false
        saveData()
    }
}
