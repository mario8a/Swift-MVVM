//
//  ToDoPreviewView.swift
//  mvvm-course
//
//  Created by Mario Abraham Ochoa Tovar on 29/07/25.
//

import SwiftUI

struct ToDoPreviewView: View {
    @EnvironmentObject private var viewModel: ToDoViewModel
    @Binding public var todo: TodoEntity?
    @State private var showedToDoCreationSheet: Bool = false
    
    var body: some View {
        
        if let safeToDo = todo {
            
            
            ZStack(alignment: .bottom) {
                Rectangle()
                    .fill(.thinMaterial)
                    .ignoresSafeArea()
                    .onTapGesture {
                        todo = nil
                    }
                VStack(spacing: 36) {
                    HStack {
                        VStack(alignment: .leading) {
                            Text(Date(),
                                 format: .dateTime
                                .weekday(.wide)
                                .day()
                                .month()
                                .year()
                                .hour()
                                .minute())
                            
                            Text(safeToDo.title)
                                .font(.title3)
                                .fontWeight(.semibold)
                        }
                        Spacer()
                        ToDoStatusView(todo: safeToDo)
                    }
                    
                    
                    if let note = safeToDo.note, !note.isEmpty {
                        Text(note)
                            .multilineTextAlignment(.center)
                    }
                    
                    HStack(spacing: 16) {
                        Button {
                            showedToDoCreationSheet = true
                        } label: {
                            Text("Editar")
                                .frame(maxWidth: .infinity)
                                .font(.headline)
                                .foregroundStyle(Color.primary)
                                .padding(.vertical, 8)
                                .padding(.horizontal, 32)
                                .overlay {
                                    Capsule(style: .circular)
                                        .stroke(Color.primary, lineWidth: 1)
                                }
                        }
                        Spacer()
                        Button {
                            viewModel.archiveToDo(safeToDo)
                            todo = nil
                        } label: {
                            Text("Archivar")
                                .frame(maxWidth: .infinity)
                                .font(.headline)
                                .foregroundStyle(Color.primary)
                                .padding(.vertical, 8)
                                .padding(.horizontal, 32)
                                .overlay {
                                    Capsule(style: .circular)
                                        .stroke(Color.primary, lineWidth: 1)
                                }
                        }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.indigo)
                .clipShape(.rect(cornerRadius: 10))
                .padding(8)
                .foregroundStyle(.white)
            }
            .frame(maxWidth: UIScreen.main.bounds.width)
            .frame(maxHeight: UIScreen.main.bounds.height)
            .zIndex(2)
            .overlay {
                if showedToDoCreationSheet {
                    ToDoSheet(
                        isShow: $showedToDoCreationSheet
                    ){
                        ToDoAddView(
                            showed: $showedToDoCreationSheet,
                            todo: safeToDo
                        )
                    }
                    .ignoresSafeArea(.keyboard)
                }
            }
            
        } else {
            EmptyView()
        }

    }
}
