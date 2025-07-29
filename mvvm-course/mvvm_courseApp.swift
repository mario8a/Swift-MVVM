//
//  mvvm_courseApp.swift
//  mvvm-course
//
//  Created by Mario Abraham Ochoa Tovar on 27/07/25.
//

import SwiftUI

@main
struct mvvm_courseApp: App {
    @StateObject private var viewModel: ToDoViewModel = ToDoViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
        }
    }
}
