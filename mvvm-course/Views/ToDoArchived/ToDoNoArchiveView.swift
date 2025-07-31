//
//  ToDoNoArchiveView.swift
//  mvvm-course
//
//  Created by Mario Abraham Ochoa Tovar on 31/07/25.
//

import SwiftUI

struct ToDoNoArchiveView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 8) {
            Text("No hay tareas archivadas")
                .font(.title2)
            Button {
                dismiss()
            } label: {
                Text("Ver todas las notas")
                    .font(.headline)
                    .foregroundStyle(Color.teal)
            }
        }
        .multilineTextAlignment(.center)
        .frame(maxWidth: 200)
    }
}
