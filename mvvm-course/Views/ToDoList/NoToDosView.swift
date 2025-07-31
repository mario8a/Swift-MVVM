//
//  NoToDosView.swift
//  mvvm-course
//
//  Created by Mario Abraham Ochoa Tovar on 31/07/25.
//

import SwiftUI

struct NoToDosView: View {
    @Binding var showedCreationSheet: Bool
    
    var body: some View {
        VStack(spacing: 8) {
            Text("No hay tareas por mostrar")
                .font(.title2)
            Button {
                showedCreationSheet.toggle()
            } label: {
                Text("Intenta crear una tarea.")
                    .font(.headline)
                    .foregroundStyle(Color.teal)
            }
        }
    }
}
