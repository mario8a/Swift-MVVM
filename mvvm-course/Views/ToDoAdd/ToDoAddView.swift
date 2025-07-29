//
//  ToDoAddView.swift
//  mvvm-course
//
//  Created by Mario Abraham Ochoa Tovar on 27/07/25.
//

import SwiftUI

struct ToDoAddView: View {
    // Env permite inyectar un conjunto de datos con la vista
    @EnvironmentObject var viewModel: ToDoViewModel
    @Binding var showed: Bool
    
    @State private var title = ""
    @State private var note = ""
    @State private var date = Date()
    
    public var todo: TodoEntity? = nil
    
    private let dateRange: ClosedRange<Date> = {
        let calendar = Calendar.current
        let startDate = Date.now
        let endDate = calendar.date(
            byAdding: .year,
            value: 10,
            to: startDate
        ) ?? startDate
        return startDate...endDate
    }()
    
    var isSavedDisabled: Bool {
        !viewModel.validateInput(ofText: title)
    }
    
    var body: some View {
        VStack(spacing: 16) {
            ToDoTextInput(
                "Ingrese nombre tarea",
                text: $title,
                label: "Tarea"
            )
            ToDoTextInput(
                "(Opcional) Escriba una descripción de la tarea",
                text: $note,
                label: "Nota"
            )
            DatePicker(
                selection: $date,
                in: dateRange
            ) {
                Text("Fecha y hora")
                    .font(.title3)
            }
            .tint(Color.primary)
            .padding(.vertical, 8)
            
            Spacer()
            
            Button{
                if let todo = todo{
                    viewModel.updateTodo(
                        todo,
                        withNewTitle: title,
                        note: note,
                        date: date
                    )
                } else {
                    viewModel.addToDo(
                        withTitle: title,
                        note: note,
                        date: date)
                }
                showed.toggle()
            } label: {
                Text("Guardar".uppercased())
                    .font(.headline)
                    .tint(Color.primary)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(isSavedDisabled ? Color(UIColor.systemGray5) : Color.teal)
                    .clipShape(.rect(cornerRadius: 19))
            }
            .disabled(isSavedDisabled)
        }
        .onAppear {
            if let todo = todo {
                title = todo.title
                note = todo.note ?? ""
                date = todo.date
            }
        }
    }
}

#Preview {
    NavigationView{
        //ToDoAddView(
          //  showed: .constant(true)
        //)
    }
}
