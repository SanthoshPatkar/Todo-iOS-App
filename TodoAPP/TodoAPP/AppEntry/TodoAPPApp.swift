//
//  TodoAPPApp.swift
//  TodoAPP
//
//  Created by Santhosh G Patkar on 15/08/25.
//

import SwiftUI

@main
struct TodoAPPApp: App {
    @StateObject var viewModel = ListViewViewModel()
    var body: some Scene {
        WindowGroup {
            NavigationView {
                ListView()
            }
            .environmentObject(viewModel)
        }
    }
}
