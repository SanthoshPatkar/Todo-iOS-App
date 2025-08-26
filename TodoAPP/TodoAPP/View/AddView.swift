//
//  AddView.swift
//  TodoAPP
//
//  Created by Santhosh G Patkar on 15/08/25.
//

import SwiftUI

struct AddView: View {
    @EnvironmentObject var viewModel: ListViewViewModel
    @Environment(\.dismiss) var dismiss
    @State var newText: String = ""
    var body: some View {
        ScrollView {
            TextField("add item", text: $newText)
                .padding(.horizontal)
                .frame(height: 55)
                .background(Color(.systemGray5))
                .cornerRadius(10)
                .padding(.horizontal)
            
            Button(action: {
                addItem()
            }) {
                Text("Save")
                    .padding(.horizontal, 30)
                    .frame(height: 40)
                    .foregroundStyle(Color.white)
                    .background(Color.accentColor)
                    .cornerRadius(5)
            }
        }
        .navigationTitle("Add Item")
    }
    
    private func addItem() {
        let item = Item(title: newText, isCompleted: false)
        viewModel.items.append(item)
        dismiss()
    }
}

#Preview {
    NavigationView {
        AddView()
    }
    .environmentObject(ListViewViewModel())
}
