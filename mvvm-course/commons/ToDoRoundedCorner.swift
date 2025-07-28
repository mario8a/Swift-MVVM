//
//  ToDoRoundedCorner.swift
//  mvvm-course
//
//  Created by Mario Abraham Ochoa Tovar on 27/07/25.
//

import SwiftUI

struct ToDoRoundedCorner: Shape {
    
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(
                width: radius,
                height: radius
            )
        )
        return Path(path.cgPath)
    }
}

#Preview {
    VStack {
        Text("Hola de nuevo")
            .padding()
            .background(Color.green)
            .clipShape(ToDoRoundedCorner(radius: 20, corners: .allCorners))
    }
}
