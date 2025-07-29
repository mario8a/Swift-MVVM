//
//  ContentView.swift
//  mvvm-course
//
//  Created by Mario Abraham Ochoa Tovar on 27/07/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationView {
            ToDoList()
        }.tint(Color.primary)
    }
}

#Preview {
    ContentView()
}
