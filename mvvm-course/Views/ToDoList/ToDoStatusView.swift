//
//  ToDoStatusView.swift
//  mvvm-course
//
//  Created by Mario Abraham Ochoa Tovar on 31/07/25.
//

import SwiftUI

struct ToDoStatusView: View {
    @EnvironmentObject private var viewModel: ToDoViewModel
    public let todo: TodoEntity
    
    public let disabled: Bool
    
    public init (
        todo: TodoEntity,
        disabled: Bool = false
    ) {
        self.todo = todo
        self.disabled = disabled
    }
    
    var body: some View {
        let imageName: String = todo.isComplete ? "checkmark.circle.fill" : "circle"
        let width: CGFloat = todo.isComplete ? 22 : 24
        let height: CGFloat = width
        
        return Image(systemName: imageName)
            .resizable()
            .frame(width: width, height: height)
            .onTapGesture {
                viewModel.updateToDoStatus(todo)
            }
            .disabled(disabled)
    }
}

#Preview {
    
}
