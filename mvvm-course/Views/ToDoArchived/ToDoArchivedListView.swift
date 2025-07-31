//
//  ToDoArchivedListView.swift
//  mvvm-course
//
//  Created by Mario Abraham Ochoa Tovar on 27/07/25.
//

import SwiftUI

struct ToDoArchivedListView: View {
    @EnvironmentObject var viewModel: ToDoViewModel
    
    private var archiveTodos: [TodoEntity] {
        viewModel.todos.filter{$0.isArchive}
    }
    
    var body: some View {
        ScrollView {
            if !archiveTodos.isEmpty {
                ForEach(archiveTodos){todo in
                    ZStack{
                        ToDoArchivedItemView(todo: todo)
                    }
                    .padding(.horizontal)
                }
            } else {
                ToDoNoArchiveView()
                    .offset(y: UIScreen.main.bounds.height * 0.35)
            }
        }
        .padding()
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle("Archivadas")
    }
}

#Preview {
    ToDoArchivedListView()
}
