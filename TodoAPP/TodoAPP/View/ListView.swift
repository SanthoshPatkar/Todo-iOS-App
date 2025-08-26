//
//  ListView.swift
//  TodoAPP
//
//  Created by Santhosh G Patkar on 15/08/25.
//

import SwiftUI

struct ListView: View {
    @EnvironmentObject var viewModel: ListViewViewModel
    
    var body: some View {
        ZStack {
            if viewModel.items.isEmpty {
                ScrollView {
                    Text("No!! To do items")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    NavigationLink("Add Items") {
                        AddView()
                    }
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 10)
                    .background(Color.blue)
                    .cornerRadius(10)
                }
                .padding(.top, 20)
              
            } else {
                List {
                    ForEach(viewModel.items) { item in
                        ListItemView(item: item)
                            .onTapGesture {
                                viewModel.onUpdateItem(item)
                            }
                    }
                    .onDelete(perform: viewModel.onDeleteItem)
                    .onMove(perform: viewModel.onMoveItem)
                }
                .listStyle(.plain)
            }
        }
        .navigationTitle("Todo List")
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                EditButton()
            }
            
            ToolbarItem(placement: .navigationBarTrailing) {
                NavigationLink("ADD") {
                    AddView()
                }
            }
        }
    }
}

#Preview {
    NavigationView {
        ListView()
            .environmentObject(ListViewViewModel())
    }
}
