//
//  ToDoAddView.swift
//  mvvm-course
//
//  Created by Mario Abraham Ochoa Tovar on 27/07/25.
//

import SwiftUI

struct ToDoAddView: View {
    var body: some View {
        VStack(spacing: 16) {
            Spacer()
            
            Button{
                
            } label: {
                Text("Guardar".uppercased())
                    .font(.headline)
                    .tint(Color.primary)
                    .padding()
                    .frame(maxWidth: .infinity)
                
                    .clipShape(.rect(cornerRadius: 19))
            }
            
        }
    }
}

#Preview {
    ToDoAddView()
}
