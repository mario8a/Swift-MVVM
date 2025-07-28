//
//  ToDoExtensions.swift
//  mvvm-course
//
//  Created by Mario Abraham Ochoa Tovar on 27/07/25.
//

import SwiftUI

extension View {
    public func cornerRadius(
        _ radius: CGFloat,
        corners: UIRectCorner
    ) -> some View {
        clipShape(
            ToDoRoundedCorner(
                radius: radius,
                corners: corners
            ))
    }
    
    public func transparentScrolling() -> some View {
        return onAppear {
            UITextView.appearance().backgroundColor = .clear
        }
    }
}

#Preview {
    VStack {
        Text("Hola mundo")
            .padding()
            .background(Color.red)
            .cornerRadius(10, corners: .allCorners)
            .transparentScrolling()
    }
}
